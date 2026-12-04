package com.skpublicservicebankofindia.ledger;

import com.skpublicservicebankofindia.config.DBConfig;
import com.skpublicservicebankofindia.dao.AccountDAO;
import com.skpublicservicebankofindia.dao.LedgerDAO;
import com.skpublicservicebankofindia.dao.TransactionDAO;
import com.skpublicservicebankofindia.model.Account;
import com.skpublicservicebankofindia.model.Transaction;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.UUID;

public class LedgerEngine {

    private final AccountDAO accountDAO = new AccountDAO();
    private final TransactionDAO transactionDAO = new TransactionDAO();
    private final LedgerDAO ledgerDAO = new LedgerDAO();

    public Transaction executeTransfer(String fromAccNumber, String toAccNumber, BigDecimal amount, String paymentMode, String channel, String idempotencyKey) throws Exception {
        if (amount == null || amount.compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("Transfer amount must be greater than zero.");
        }

        Connection conn = null;
        try {
            conn = DBConfig.getConnection();
            conn.setAutoCommit(false);

            String key = (idempotencyKey != null && !idempotencyKey.trim().isEmpty()) ? idempotencyKey : UUID.randomUUID().toString();

            // 1. Check Idempotency Key
            Transaction existing = transactionDAO.findByIdempotencyKey(key, conn);
            if (existing != null) {
                conn.rollback();
                return existing;
            }

            // 2. Lock Source Account for Update
            Account fromAccount = accountDAO.findForUpdate(fromAccNumber, conn);
            if (fromAccount == null) {
                throw new IllegalArgumentException("Source account does not exist.");
            }

            if (!"ACTIVE".equalsIgnoreCase(fromAccount.getStatus())) {
                throw new IllegalStateException("Source account is not active.");
            }

            if (fromAccount.getAvailableBalance().compareTo(amount) < 0) {
                throw new IllegalStateException("Insufficient funds available in account.");
            }

            // 3. Lock Target Account for Update
            Account toAccount = accountDAO.findForUpdate(toAccNumber, conn);
            if (toAccount == null) {
                throw new IllegalArgumentException("Destination account does not exist.");
            }

            if (!"ACTIVE".equalsIgnoreCase(toAccount.getStatus())) {
                throw new IllegalStateException("Destination account is not active.");
            }

            // 4. Create Transaction Master Record
            Transaction txn = new Transaction();
            txn.setTransactionRef("TXN-" + System.currentTimeMillis() + "-" + (int)(Math.random() * 1000));
            txn.setIdempotencyKey(key);
            txn.setFromAccountId(fromAccount.getAccountId());
            txn.setToAccountId(toAccount.getAccountId());
            txn.setAmount(amount);
            txn.setFee(BigDecimal.ZERO);
            txn.setChannel(channel != null ? channel : "WEB");
            txn.setTransactionType("TRANSFER");
            txn.setPaymentMode(paymentMode != null ? paymentMode : "INTERNAL");
            txn.setStatus("PROCESSING");

            long txnId = transactionDAO.createTransaction(txn, conn);
            txn.setTransactionId(txnId);

            // 5. Calculate New Balances
            BigDecimal newFromBalance = fromAccount.getAvailableBalance().subtract(amount);
            BigDecimal newToBalance = toAccount.getAvailableBalance().add(amount);

            // 6. Update Accounts Balance in DB
            ledgerDAO.updateAccountBalance(fromAccount.getAccountId(), newFromBalance, newFromBalance, conn);
            ledgerDAO.updateAccountBalance(toAccount.getAccountId(), newToBalance, newToBalance, conn);

            // 7. Write Double-Entry Ledger Records
            // Debit Entry (Source Account)
            ledgerDAO.createLedgerEntry(txnId, fromAccount.getAccountId(), "DEBIT", amount, newFromBalance, "Fund transfer to Account " + toAccNumber, conn);
            // Credit Entry (Destination Account)
            ledgerDAO.createLedgerEntry(txnId, toAccount.getAccountId(), "CREDIT", amount, newToBalance, "Fund transfer from Account " + fromAccNumber, conn);

            // 8. Update Transaction Status to SUCCESS
            transactionDAO.updateTransactionStatus(txnId, "SUCCESS", null, conn);
            txn.setStatus("SUCCESS");

            // 9. Generate Two-Side Sender and Receiver Notifications & Outbox Events
            try (PreparedStatement notifStmt = conn.prepareStatement(
                    "INSERT INTO notifications (customer_id, transaction_id, notification_type, title, message) VALUES (?, ?, ?, ?, ?)")) {
                // Sender Notification
                notifStmt.setLong(1, fromAccount.getCustomerId());
                notifStmt.setLong(2, txnId);
                notifStmt.setString(3, "PAYMENT_SENT");
                notifStmt.setString(4, "Payment Sent Successfully");
                notifStmt.setString(5, "You sent ₹ " + amount + " successfully.");
                notifStmt.executeUpdate();

                // Receiver Notification
                notifStmt.setLong(1, toAccount.getCustomerId());
                notifStmt.setLong(2, txnId);
                notifStmt.setString(3, "PAYMENT_RECEIVED");
                notifStmt.setString(4, "Payment Received");
                notifStmt.setString(5, "You received ₹ " + amount + " successfully.");
                notifStmt.executeUpdate();
            }

            try (PreparedStatement eventStmt = conn.prepareStatement(
                    "INSERT INTO payment_notification_events (transaction_id, customer_id, event_type, idempotency_key) VALUES (?, ?, ?, ?) ON DUPLICATE KEY UPDATE event_status=VALUES(event_status)")) {
                // Sender Event
                eventStmt.setLong(1, txnId);
                eventStmt.setLong(2, fromAccount.getCustomerId());
                eventStmt.setString(3, "PAYMENT_SENT_SUCCESS");
                eventStmt.setString(4, key + "-SENDER");
                eventStmt.executeUpdate();

                // Receiver Event
                eventStmt.setLong(1, txnId);
                eventStmt.setLong(2, toAccount.getCustomerId());
                eventStmt.setString(3, "PAYMENT_RECEIVED_SUCCESS");
                eventStmt.setString(4, key + "-RECEIVER");
                eventStmt.executeUpdate();
            }

            // Commit Transaction
            conn.commit();
            return txn;

        } catch (Exception e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
            throw e;
        } finally {
            if (conn != null) {
                try { conn.setAutoCommit(true); conn.close(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
        }
    }
}
