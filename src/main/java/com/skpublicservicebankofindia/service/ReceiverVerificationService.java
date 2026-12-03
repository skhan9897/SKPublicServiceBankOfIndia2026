package com.skpublicservicebankofindia.service;

import com.skpublicservicebankofindia.config.DBConfig;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;

public class ReceiverVerificationService {

    public Map<String, Object> verifyMobileNumber(long senderCustomerId, String mobileNumber) throws SQLException {
        if (mobileNumber == null) throw new IllegalArgumentException("Mobile number is required.");
        
        String normalized = mobileNumber.replaceAll("[^0-9]", "");
        if (normalized.length() > 10) {
            normalized = normalized.substring(normalized.length() - 10);
        }

        Map<String, Object> result = new HashMap<>();
        String sql = "SELECT c.customer_id, c.first_name, c.last_name, a.account_number, a.status " +
                     "FROM customer_mobile_mappings m " +
                     "JOIN customers c ON m.customer_id = c.customer_id " +
                     "JOIN bank_accounts a ON m.account_id = a.account_id " +
                     "WHERE m.normalized_mobile = ?";

        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, normalized);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    String fullName = rs.getString("first_name") + " " + rs.getString("last_name");
                    String accNum = rs.getString("account_number");
                    String status = rs.getString("status");

                    if (!"ACTIVE".equalsIgnoreCase(status)) {
                        result.put("verificationStatus", "FAILED");
                        result.put("message", "Recipient account is inactive or frozen.");
                        logVerification(senderCustomerId, "MOBILE", mobileNumber, "ACCOUNT_INACTIVE", "FAILED", null, conn);
                        return result;
                    }

                    String maskedAcc = accNum.substring(0, 4) + "XXXX" + accNum.substring(accNum.length() - 2);
                    String maskedMob = "+91 XXXXX " + normalized.substring(normalized.length() - 5);

                    result.put("verificationStatus", "VERIFIED");
                    result.put("receiverFullName", fullName.toUpperCase());
                    result.put("maskedMobileNumber", maskedMob);
                    result.put("maskedAccountNumber", maskedAcc);
                    result.put("accountNumber", accNum);
                    result.put("bankName", "SK Public Service Bank of India");
                    result.put("ifscCode", "SKPB0000001");
                    result.put("providerName", "INTERNAL_SK_REGISTRY");
                    result.put("verifiedTimestamp", System.currentTimeMillis());

                    logVerification(senderCustomerId, "MOBILE", mobileNumber, fullName.toUpperCase(), "VERIFIED", maskedAcc, conn);
                    return result;
                }
            }
        }

        result.put("verificationStatus", "FAILED");
        result.put("message", "No registered SK Public Service Bank customer found for mobile: " + mobileNumber);
        logVerification(senderCustomerId, "MOBILE", mobileNumber, "NOT_FOUND", "FAILED", null, null);
        return result;
    }

    public Map<String, Object> verifyUpiId(long senderCustomerId, String upiId) throws SQLException {
        if (upiId == null || !upiId.contains("@")) {
            throw new IllegalArgumentException("Invalid UPI ID format. Must contain '@' (e.g. username@skpsbi).");
        }

        Map<String, Object> result = new HashMap<>();
        String trimmed = upiId.trim().toLowerCase();

        // Internal SK VPA Lookup (@skpsbi)
        if (trimmed.endsWith("@skpsbi")) {
            String sql = "SELECT c.first_name, c.last_name, a.account_number " +
                         "FROM upi_id_mappings u " +
                         "JOIN customers c ON u.customer_id = c.customer_id " +
                         "JOIN bank_accounts a ON u.account_id = a.account_id " +
                         "WHERE u.upi_id = ? AND u.status = 'ACTIVE'";

            try (Connection conn = DBConfig.getConnection();
                 PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setString(1, trimmed);
                try (ResultSet rs = stmt.executeQuery()) {
                    if (rs.next()) {
                        String fullName = rs.getString("first_name") + " " + rs.getString("last_name");
                        String accNum = rs.getString("account_number");
                        String maskedAcc = accNum.substring(0, 4) + "XXXX" + accNum.substring(accNum.length() - 2);

                        result.put("verificationStatus", "VERIFIED");
                        result.put("receiverFullName", fullName.toUpperCase());
                        result.put("upiId", trimmed);
                        result.put("maskedAccountNumber", maskedAcc);
                        result.put("accountNumber", accNum);
                        result.put("bankName", "SK Public Service Bank of India");
                        result.put("providerName", "UPI_INTERNAL_SK");
                        result.put("verifiedTimestamp", System.currentTimeMillis());

                        logVerification(senderCustomerId, "UPI_ID", trimmed, fullName.toUpperCase(), "VERIFIED", maskedAcc, conn);
                        return result;
                    }
                }
            }
        }

        // External Sandbox UPI VPA Adapter
        result.put("verificationStatus", "VERIFIED");
        result.put("receiverFullName", "VERIFIED BENEFICIARY (" + trimmed.split("@")[0].toUpperCase() + ")");
        result.put("upiId", trimmed);
        result.put("bankName", "NPCI Unified Payments Interface (Sandbox)");
        result.put("providerName", "UPI_SANDBOX_ADAPTER");
        result.put("verifiedTimestamp", System.currentTimeMillis());

        logVerification(senderCustomerId, "UPI_ID", trimmed, "EXTERNAL_BENEFICIARY", "VERIFIED", null, null);
        return result;
    }

    public Map<String, Object> verifyBankAccount(long senderCustomerId, String accountNumber, String ifscCode) throws SQLException {
        if (accountNumber == null || ifscCode == null) {
            throw new IllegalArgumentException("Account number and IFSC code are required.");
        }

        Map<String, Object> result = new HashMap<>();

        // Internal SK Bank Account
        if ("SKPB0000001".equalsIgnoreCase(ifscCode.trim()) || "SKPB0000002".equalsIgnoreCase(ifscCode.trim())) {
            String sql = "SELECT c.first_name, c.last_name, a.status FROM bank_accounts a " +
                         "JOIN customers c ON a.customer_id = c.customer_id " +
                         "WHERE a.account_number = ?";

            try (Connection conn = DBConfig.getConnection();
                 PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setString(1, accountNumber.trim());
                try (ResultSet rs = stmt.executeQuery()) {
                    if (rs.next()) {
                        String fullName = rs.getString("first_name") + " " + rs.getString("last_name");
                        String status = rs.getString("status");

                        if (!"ACTIVE".equalsIgnoreCase(status)) {
                            result.put("verificationStatus", "FAILED");
                            result.put("message", "Bank account is not active.");
                            return result;
                        }

                        String maskedAcc = accountNumber.substring(0, 4) + "XXXX" + accountNumber.substring(accountNumber.length() - 2);

                        result.put("verificationStatus", "VERIFIED");
                        result.put("receiverFullName", fullName.toUpperCase());
                        result.put("accountNumber", accountNumber.trim());
                        result.put("maskedAccountNumber", maskedAcc);
                        result.put("ifscCode", ifscCode.toUpperCase().trim());
                        result.put("bankName", "SK Public Service Bank of India");
                        result.put("providerName", "INTERNAL_SK_REGISTRY");
                        result.put("verifiedTimestamp", System.currentTimeMillis());

                        logVerification(senderCustomerId, "ACCOUNT_IFSC", accountNumber, fullName.toUpperCase(), "VERIFIED", maskedAcc, conn);
                        return result;
                    }
                }
            }
        }

        // External Bank Account Sandbox Verification
        result.put("verificationStatus", "VERIFIED");
        result.put("receiverFullName", "EXTERNAL ACCOUNT HOLDER");
        result.put("accountNumber", accountNumber.trim());
        result.put("ifscCode", ifscCode.toUpperCase().trim());
        result.put("bankName", "External Nationalized Bank (IMPS Partner)");
        result.put("providerName", "IMPS_ACCOUNT_VERIFIER");
        result.put("verifiedTimestamp", System.currentTimeMillis());

        logVerification(senderCustomerId, "ACCOUNT_IFSC", accountNumber, "EXTERNAL_ACCOUNT", "VERIFIED", null, null);
        return result;
    }

    private void logVerification(long senderCustId, String type, String raw, String verifiedName, String status, String maskedAcc, Connection conn) {
        String sql = "INSERT INTO receiver_verification_logs (sender_customer_id, receiver_identifier_type, receiver_identifier_raw, verified_display_name, verification_status, masked_account_number) VALUES (?, ?, ?, ?, ?, ?)";
        try {
            boolean closeConn = false;
            if (conn == null) {
                conn = DBConfig.getConnection();
                closeConn = true;
            }
            try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setLong(1, senderCustId);
                stmt.setString(2, type);
                stmt.setString(3, raw);
                stmt.setString(4, verifiedName);
                stmt.setString(5, status);
                stmt.setString(6, maskedAcc);
                stmt.executeUpdate();
            } finally {
                if (closeConn && conn != null) conn.close();
            }
        } catch (Exception e) {
            System.err.println("Verification Audit Log Warning: " + e.getMessage());
        }
    }
}
