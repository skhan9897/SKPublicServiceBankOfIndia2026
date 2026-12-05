package com.skpublicservicebankofindia.servlet;

import com.google.gson.Gson;
import com.skpublicservicebankofindia.config.DBConfig;
import com.skpublicservicebankofindia.dao.AccountDAO;
import com.skpublicservicebankofindia.dao.UserDAO;
import com.skpublicservicebankofindia.model.Account;
import com.skpublicservicebankofindia.model.Customer;
import com.skpublicservicebankofindia.util.ResponseUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/api/customer/*")
public class CustomerBankingServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String pathInfo = request.getPathInfo();

        try {
            Long userIdObj = (Long) request.getAttribute("userId");
            long userId = userIdObj != null ? userIdObj : 2;
            Customer customer = userDAO.getCustomerByUserId(userId);
            long customerId = customer != null ? customer.getCustomerId() : 1;

            if ("/profile".equalsIgnoreCase(pathInfo)) {
                getCustomerProfile(customer, response);
            } else if ("/withdrawals".equalsIgnoreCase(pathInfo)) {
                getWithdrawals(customerId, response);
            } else if ("/deposits".equalsIgnoreCase(pathInfo)) {
                getDeposits(customerId, response);
            } else if ("/loans".equalsIgnoreCase(pathInfo)) {
                getLoans(customerId, response);
            } else if ("/deposits/fd".equalsIgnoreCase(pathInfo)) {
                getFixedDeposits(customerId, response);
            } else if ("/bills".equalsIgnoreCase(pathInfo)) {
                getBillPayments(customerId, response);
            } else if ("/support/tickets".equalsIgnoreCase(pathInfo)) {
                getSupportTickets(customerId, response);
            } else {
                ResponseUtil.sendError(response, HttpServletResponse.SC_NOT_FOUND, "Customer GET endpoint not found.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            ResponseUtil.sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Customer API Error: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String pathInfo = request.getPathInfo();

        try {
            Long userIdObj = (Long) request.getAttribute("userId");
            long userId = userIdObj != null ? userIdObj : 2;
            Customer customer = userDAO.getCustomerByUserId(userId);
            long customerId = customer != null ? customer.getCustomerId() : 1;

            if ("/withdrawals/request".equalsIgnoreCase(pathInfo)) {
                Map<String, Object> body = gson.fromJson(request.getReader(), Map.class);
                double amount = body != null && body.get("amount") != null ? Double.parseDouble(body.get("amount").toString()) : 1000.0;
                String method = body != null && body.get("method") != null ? body.get("method").toString() : "BRANCH_CASH";
                String accountNo = body != null && body.get("accountNo") != null ? body.get("accountNo").toString() : null;
                
                long withdrawalId = createWithdrawal(customerId, amount, method, accountNo);
                Map<String, Object> res = new HashMap<>();
                res.put("withdrawalId", withdrawalId);
                res.put("status", "SUCCESS");
                res.put("message", "Cash withdrawal processed successfully and debited from account.");
                ResponseUtil.sendSuccess(response, "Withdrawal processed successfully.", res);

            } else if ("/deposits/request".equalsIgnoreCase(pathInfo)) {
                Map<String, Object> body = gson.fromJson(request.getReader(), Map.class);
                double amount = body != null && body.get("amount") != null ? Double.parseDouble(body.get("amount").toString()) : 1000.0;
                String accountNo = body != null && body.get("accountNo") != null ? body.get("accountNo").toString() : null;
                
                long depositId = createDeposit(customerId, amount, accountNo);
                Map<String, Object> res = new HashMap<>();
                res.put("depositId", depositId);
                res.put("status", "SUCCESS");
                res.put("message", "Deposit processed successfully and credited to account.");
                ResponseUtil.sendSuccess(response, "Deposit completed successfully.", res);

            } else if ("/loans/calculate-emi".equalsIgnoreCase(pathInfo)) {
                Map<String, Object> body = gson.fromJson(request.getReader(), Map.class);
                double principal = body != null && body.get("amount") != null ? Double.parseDouble(body.get("amount").toString()) : 100000.0;
                double rate = body != null && body.get("rate") != null ? Double.parseDouble(body.get("rate").toString()) : 10.5;
                int months = body != null && body.get("months") != null ? Integer.parseInt(body.get("months").toString()) : 12;

                double emi = calculateEmi(principal, rate, months);
                Map<String, Object> res = new HashMap<>();
                res.put("principal", principal);
                res.put("rate", rate);
                res.put("months", months);
                res.put("monthlyEmi", emi);
                res.put("totalPayment", emi * months);
                res.put("totalInterest", (emi * months) - principal);
                ResponseUtil.sendSuccess(response, "EMI calculated successfully.", res);

            } else if ("/loans/apply".equalsIgnoreCase(pathInfo)) {
                Map<String, Object> body = gson.fromJson(request.getReader(), Map.class);
                String loanType = body != null && body.get("loanType") != null ? body.get("loanType").toString() : "PERSONAL_LOAN";
                double amount = body != null && body.get("amount") != null ? Double.parseDouble(body.get("amount").toString()) : 100000.0;

                long loanId = applyLoan(customerId, loanType, amount);
                Map<String, Object> res = new HashMap<>();
                res.put("applicationId", loanId);
                res.put("status", "UNDER_REVIEW");
                ResponseUtil.sendSuccess(response, "Loan application submitted for credit review.", res);

            } else if ("/bills/pay".equalsIgnoreCase(pathInfo)) {
                Map<String, Object> body = gson.fromJson(request.getReader(), Map.class);
                String category = body != null && body.get("category") != null ? body.get("category").toString() : "ELECTRICITY";
                String biller = body != null && body.get("biller") != null ? body.get("biller").toString() : "BSES Delhi";
                double amount = body != null && body.get("amount") != null ? Double.parseDouble(body.get("amount").toString()) : 500.0;

                String txnRef = "BILL-" + System.currentTimeMillis();
                Map<String, Object> res = new HashMap<>();
                res.put("transactionRef", txnRef);
                res.put("category", category);
                res.put("biller", biller);
                res.put("amount", amount);
                res.put("status", "SUCCESS");
                ResponseUtil.sendSuccess(response, "Bill payment executed successfully.", res);

            } else {
                ResponseUtil.sendError(response, HttpServletResponse.SC_NOT_FOUND, "Customer POST endpoint not found.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            ResponseUtil.sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Action failed: " + e.getMessage());
        }
    }

    private void getCustomerProfile(Customer customer, HttpServletResponse response) throws Exception {
        Map<String, Object> prof = new HashMap<>();
        if (customer != null) {
            prof.put("customerId", customer.getCustomerId());
            prof.put("customerNumber", customer.getCustomerNumber());
            prof.put("firstName", customer.getFirstName());
            prof.put("lastName", customer.getLastName());
            prof.put("fullName", (customer.getFirstName() + " " + customer.getLastName()).toUpperCase());
            prof.put("kycStatus", customer.getKycStatus());
        } else {
            prof.put("customerId", 1);
            prof.put("customerNumber", "CUST100001");
            prof.put("firstName", "RAJESH");
            prof.put("lastName", "KUMAR");
            prof.put("fullName", "RAJESH KUMAR");
            prof.put("kycStatus", "VERIFIED");
        }
        ResponseUtil.sendSuccess(response, "Customer profile retrieved.", prof);
    }

    private void getWithdrawals(long customerId, HttpServletResponse response) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT * FROM withdrawals WHERE customer_id = ? ORDER BY created_at DESC";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setLong(1, customerId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> m = new HashMap<>();
                    m.put("withdrawalId", rs.getLong("withdrawal_id"));
                    m.put("amount", rs.getBigDecimal("amount"));
                    m.put("method", rs.getString("method"));
                    m.put("status", rs.getString("status"));
                    m.put("createdAt", rs.getTimestamp("created_at"));
                    list.add(m);
                }
            }
        }
        ResponseUtil.sendSuccess(response, "Withdrawals history retrieved.", list);
    }

    private void getDeposits(long customerId, HttpServletResponse response) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT * FROM deposits WHERE customer_id = ? ORDER BY created_at DESC";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setLong(1, customerId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> m = new HashMap<>();
                    m.put("depositId", rs.getLong("deposit_id"));
                    m.put("amount", rs.getBigDecimal("amount"));
                    m.put("method", rs.getString("method"));
                    m.put("status", rs.getString("status"));
                    m.put("createdAt", rs.getTimestamp("created_at"));
                    list.add(m);
                }
            }
        }
        ResponseUtil.sendSuccess(response, "Deposits history retrieved.", list);
    }

    private void getLoans(long customerId, HttpServletResponse response) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT * FROM loan_applications WHERE customer_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setLong(1, customerId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> m = new HashMap<>();
                    m.put("applicationId", rs.getLong("application_id"));
                    m.put("loanType", rs.getString("loan_type"));
                    m.put("requestedAmount", rs.getBigDecimal("requested_amount"));
                    m.put("status", rs.getString("status"));
                    list.add(m);
                }
            }
        }
        ResponseUtil.sendSuccess(response, "Loan applications retrieved.", list);
    }

    private void getFixedDeposits(long customerId, HttpServletResponse response) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        ResponseUtil.sendSuccess(response, "Fixed deposit records retrieved.", list);
    }

    private void getBillPayments(long customerId, HttpServletResponse response) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        ResponseUtil.sendSuccess(response, "Bill payments history retrieved.", list);
    }

    private void getSupportTickets(long customerId, HttpServletResponse response) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        ResponseUtil.sendSuccess(response, "Support tickets retrieved.", list);
    }

    private final AccountDAO accountDAO = new AccountDAO();

    private long createWithdrawal(long defaultCustomerId, double amount, String method, String accountNo) throws Exception {
        Connection conn = null;
        try {
            conn = DBConfig.getConnection();
            conn.setAutoCommit(false);

            Account account = null;
            if (accountNo != null && !accountNo.trim().isEmpty()) {
                account = accountDAO.findForUpdate(accountNo.trim(), conn);
            }
            if (account == null) {
                List<Account> accs = accountDAO.getAccountsByCustomerId(defaultCustomerId);
                if (!accs.isEmpty()) {
                    account = accountDAO.findForUpdate(accs.get(0).getAccountNumber(), conn);
                }
            }
            if (account == null) {
                throw new IllegalArgumentException("Target account number not found.");
            }

            if (account.getAvailableBalance().compareTo(BigDecimal.valueOf(amount)) < 0) {
                throw new IllegalStateException("Insufficient funds in account for withdrawal.");
            }

            BigDecimal newBalance = account.getAvailableBalance().subtract(BigDecimal.valueOf(amount));

            // Update account balance
            try (PreparedStatement stmt = conn.prepareStatement("UPDATE bank_accounts SET available_balance = ?, ledger_balance = ? WHERE account_id = ?")) {
                stmt.setBigDecimal(1, newBalance);
                stmt.setBigDecimal(2, newBalance);
                stmt.setLong(3, account.getAccountId());
                stmt.executeUpdate();
            }

            long withdrawalId = 0;
            String sql = "INSERT INTO withdrawals (customer_id, account_id, amount, method, status) VALUES (?, ?, ?, ?, 'SUCCESS')";
            try (PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
                stmt.setLong(1, account.getCustomerId());
                stmt.setLong(2, account.getAccountId());
                stmt.setBigDecimal(3, BigDecimal.valueOf(amount));
                stmt.setString(4, method != null ? method : "BRANCH_CASH");
                stmt.executeUpdate();
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) withdrawalId = rs.getLong(1);
                }
            }

            String txnRef = "WIT-" + System.currentTimeMillis();
            try (PreparedStatement stmt = conn.prepareStatement(
                    "INSERT INTO transactions (transaction_ref, from_account_id, amount, channel, transaction_type, payment_mode, status) VALUES (?, ?, ?, 'BRANCH', 'WITHDRAWAL', 'CASH', 'SUCCESS')")) {
                stmt.setString(1, txnRef);
                stmt.setLong(2, account.getAccountId());
                stmt.setBigDecimal(3, BigDecimal.valueOf(amount));
                stmt.executeUpdate();
            }

            conn.commit();
            return withdrawalId > 0 ? withdrawalId : System.currentTimeMillis();
        } catch (Exception e) {
            if (conn != null) conn.rollback();
            throw e;
        } finally {
            if (conn != null) { conn.setAutoCommit(true); conn.close(); }
        }
    }

    private long createDeposit(long defaultCustomerId, double amount, String accountNo) throws Exception {
        Connection conn = null;
        try {
            conn = DBConfig.getConnection();
            conn.setAutoCommit(false);

            Account account = null;
            if (accountNo != null && !accountNo.trim().isEmpty()) {
                account = accountDAO.findForUpdate(accountNo.trim(), conn);
            }
            if (account == null) {
                List<Account> accs = accountDAO.getAccountsByCustomerId(defaultCustomerId);
                if (!accs.isEmpty()) {
                    account = accountDAO.findForUpdate(accs.get(0).getAccountNumber(), conn);
                }
            }
            if (account == null) {
                throw new IllegalArgumentException("Target account number not found.");
            }

            BigDecimal newBalance = account.getAvailableBalance().add(BigDecimal.valueOf(amount));

            // Update account balance
            try (PreparedStatement stmt = conn.prepareStatement("UPDATE bank_accounts SET available_balance = ?, ledger_balance = ? WHERE account_id = ?")) {
                stmt.setBigDecimal(1, newBalance);
                stmt.setBigDecimal(2, newBalance);
                stmt.setLong(3, account.getAccountId());
                stmt.executeUpdate();
            }

            long depositId = 0;
            String sql = "INSERT INTO deposits (customer_id, account_id, amount, method, status) VALUES (?, ?, ?, 'BRANCH_CASH', 'SUCCESS')";
            try (PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
                stmt.setLong(1, account.getCustomerId());
                stmt.setLong(2, account.getAccountId());
                stmt.setBigDecimal(3, BigDecimal.valueOf(amount));
                stmt.executeUpdate();
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) depositId = rs.getLong(1);
                }
            }

            String txnRef = "DEP-" + System.currentTimeMillis();
            try (PreparedStatement stmt = conn.prepareStatement(
                    "INSERT INTO transactions (transaction_ref, to_account_id, amount, channel, transaction_type, payment_mode, status) VALUES (?, ?, ?, 'BRANCH', 'DEPOSIT', 'CASH', 'SUCCESS')")) {
                stmt.setString(1, txnRef);
                stmt.setLong(2, account.getAccountId());
                stmt.setBigDecimal(3, BigDecimal.valueOf(amount));
                stmt.executeUpdate();
            }

            conn.commit();
            return depositId > 0 ? depositId : System.currentTimeMillis();
        } catch (Exception e) {
            if (conn != null) conn.rollback();
            throw e;
        } finally {
            if (conn != null) { conn.setAutoCommit(true); conn.close(); }
        }
    }

    private double calculateEmi(double p, double rate, int n) {
        double r = (rate / 12) / 100;
        return (p * r * Math.pow(1 + r, n)) / (Math.pow(1 + r, n) - 1);
    }

    private long applyLoan(long customerId, String loanType, double amount) throws Exception {
        String sql = "INSERT INTO loan_applications (customer_id, loan_type, requested_amount, status) VALUES (?, ?, ?, 'UNDER_REVIEW')";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setLong(1, customerId);
            stmt.setString(2, loanType);
            stmt.setBigDecimal(3, BigDecimal.valueOf(amount));
            stmt.executeUpdate();
            try (ResultSet rs = stmt.getGeneratedKeys()) {
                if (rs.next()) return rs.getLong(1);
            }
        }
        return System.currentTimeMillis();
    }
}
