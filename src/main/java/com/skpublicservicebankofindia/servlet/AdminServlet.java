package com.skpublicservicebankofindia.servlet;

import com.skpublicservicebankofindia.config.DBConfig;
import com.skpublicservicebankofindia.util.ResponseUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/api/admin/*")
public class AdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String pathInfo = request.getPathInfo();
        
        try {
            if ("/dashboard-stats".equalsIgnoreCase(pathInfo) || pathInfo == null || "/".equals(pathInfo)) {
                getDashboardStats(response);
            } else if ("/customers".equalsIgnoreCase(pathInfo)) {
                getCustomers(response);
            } else if ("/accounts".equalsIgnoreCase(pathInfo)) {
                getAccounts(response);
            } else if ("/transactions".equalsIgnoreCase(pathInfo)) {
                getTransactions(response);
            } else if ("/kyc".equalsIgnoreCase(pathInfo)) {
                getKycRecords(response);
            } else if ("/loans".equalsIgnoreCase(pathInfo)) {
                getLoans(response);
            } else if ("/employees".equalsIgnoreCase(pathInfo)) {
                getEmployees(response);
            } else if ("/maker-checker".equalsIgnoreCase(pathInfo)) {
                getMakerCheckerQueue(response);
            } else if ("/reports".equalsIgnoreCase(pathInfo)) {
                getFinancialReportData(response);
            } else {
                ResponseUtil.sendError(response, HttpServletResponse.SC_NOT_FOUND, "Admin endpoint not found.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            ResponseUtil.sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Admin API Error: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String pathInfo = request.getPathInfo();

        try {
            if ("/customers/freeze".equalsIgnoreCase(pathInfo)) {
                String uidParam = request.getParameter("userId");
                long userId = uidParam != null ? Long.parseLong(uidParam) : 1;
                boolean freeze = Boolean.parseBoolean(request.getParameter("freeze"));
                updateUserFreezeStatus(userId, freeze);
                ResponseUtil.sendSuccess(response, "Customer freeze status updated successfully.", null);

            } else if ("/customers/block".equalsIgnoreCase(pathInfo)) {
                String uidParam = request.getParameter("userId");
                long userId = uidParam != null ? Long.parseLong(uidParam) : 1;
                boolean block = Boolean.parseBoolean(request.getParameter("block"));
                updateUserBlockStatus(userId, block);
                ResponseUtil.sendSuccess(response, "Customer block status updated successfully.", null);

            } else if ("/maker-checker/action".equalsIgnoreCase(pathInfo)) {
                String appParam = request.getParameter("approvalId");
                long approvalId = appParam != null ? Long.parseLong(appParam) : 1;
                String action = request.getParameter("action"); // APPROVE / REJECT
                processMakerCheckerAction(approvalId, action != null ? action : "APPROVE");
                ResponseUtil.sendSuccess(response, "Operation " + action + " completed.", null);

            } else {
                ResponseUtil.sendError(response, HttpServletResponse.SC_NOT_FOUND, "Admin POST endpoint not found.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            ResponseUtil.sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Admin action failed: " + e.getMessage());
        }
    }

    private void getDashboardStats(HttpServletResponse response) throws Exception {
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement()) {

            Map<String, Object> stats = new HashMap<>();

            try (ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM customers")) {
                if (rs.next()) stats.put("totalCustomers", rs.getInt(1));
            }
            try (ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM users WHERE is_active = 1 AND is_frozen = 0 AND user_type = 'CUSTOMER'")) {
                if (rs.next()) stats.put("activeCustomers", rs.getInt(1));
            }
            try (ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM users WHERE is_frozen = 1")) {
                if (rs.next()) stats.put("blockedCustomers", rs.getInt(1));
            }
            try (ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM bank_accounts")) {
                if (rs.next()) stats.put("totalAccounts", rs.getInt(1));
            }
            try (ResultSet rs = stmt.executeQuery("SELECT COALESCE(SUM(amount), 0) FROM deposits WHERE status = 'SUCCESS'")) {
                if (rs.next()) stats.put("todaysDeposits", rs.getBigDecimal(1));
            }
            try (ResultSet rs = stmt.executeQuery("SELECT COALESCE(SUM(amount), 0) FROM withdrawals")) {
                if (rs.next()) stats.put("todaysWithdrawals", rs.getBigDecimal(1));
            }
            try (ResultSet rs = stmt.executeQuery("SELECT COALESCE(SUM(amount), 0) FROM transactions WHERE status = 'SUCCESS'")) {
                if (rs.next()) stats.put("todaysTransfers", rs.getBigDecimal(1));
            }
            try (ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM transactions WHERE status = 'SUCCESS'")) {
                if (rs.next()) stats.put("successfulPayments", rs.getInt(1));
            }

            // Pending Request Metrics
            try (ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM loan_applications WHERE status = 'PENDING' OR status = 'UNDER_REVIEW'")) {
                if (rs.next()) stats.put("pendingLoans", rs.getInt(1));
            }
            try (ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM kyc_records WHERE verification_status = 'PENDING'")) {
                if (rs.next()) stats.put("pendingKyc", rs.getInt(1));
            }
            try (ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM withdrawals WHERE status = 'PENDING'")) {
                if (rs.next()) stats.put("pendingWithdrawals", rs.getInt(1));
            }
            try (ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM notifications WHERE status = 'UNREAD'")) {
                if (rs.next()) stats.put("pendingTickets", rs.getInt(1));
            }

            ResponseUtil.sendSuccess(response, "Admin dashboard statistics retrieved.", stats);
        }
    }

    private void getCustomers(HttpServletResponse response) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT c.*, COALESCE(u.username, 'customer') AS username, COALESCE(u.email, '') AS email, COALESCE(u.mobile, '') AS mobile, u.is_active, u.is_frozen FROM customers c LEFT JOIN users u ON c.user_id = u.user_id ORDER BY c.customer_id DESC";
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("customerId", rs.getLong("customer_id"));
                map.put("userId", rs.getLong("user_id"));
                map.put("customerNumber", rs.getString("customer_number"));
                map.put("fullName", rs.getString("first_name") + " " + rs.getString("last_name"));
                map.put("username", rs.getString("username"));
                map.put("email", rs.getString("email"));
                map.put("mobile", rs.getString("mobile"));
                map.put("kycStatus", rs.getString("kyc_status"));
                map.put("isFrozen", rs.getBoolean("is_frozen"));
                list.add(map);
            }
        }
        ResponseUtil.sendSuccess(response, "Customers list retrieved.", list);
    }

    private void getAccounts(HttpServletResponse response) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT a.*, COALESCE(c.first_name, 'Valued') AS first_name, COALESCE(c.last_name, 'Customer') AS last_name, COALESCE(t.type_name, 'SAVINGS') AS type_name FROM bank_accounts a LEFT JOIN customers c ON a.customer_id = c.customer_id LEFT JOIN account_types t ON a.type_id = t.type_id ORDER BY a.account_id DESC";
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("accountId", rs.getLong("account_id"));
                map.put("accountNumber", rs.getString("account_number"));
                map.put("customerName", rs.getString("first_name") + " " + rs.getString("last_name"));
                map.put("typeName", rs.getString("type_name"));
                map.put("availableBalance", rs.getBigDecimal("available_balance"));
                map.put("status", rs.getString("status"));
                list.add(map);
            }
        }
        ResponseUtil.sendSuccess(response, "Accounts list retrieved.", list);
    }

    private void getTransactions(HttpServletResponse response) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT * FROM transactions ORDER BY created_at DESC LIMIT 50";
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("transactionId", rs.getLong("transaction_id"));
                map.put("transactionRef", rs.getString("transaction_ref"));
                map.put("amount", rs.getBigDecimal("amount"));
                map.put("channel", rs.getString("channel"));
                map.put("type", rs.getString("transaction_type"));
                map.put("mode", rs.getString("payment_mode"));
                map.put("status", rs.getString("status"));
                map.put("createdAt", rs.getTimestamp("created_at"));
                list.add(map);
            }
        }
        ResponseUtil.sendSuccess(response, "Master transaction audit list retrieved.", list);
    }

    private void getKycRecords(HttpServletResponse response) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT k.*, c.first_name, c.last_name FROM kyc_records k JOIN customers c ON k.customer_id = c.customer_id";
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("kycId", rs.getLong("kyc_id"));
                map.put("customerName", rs.getString("first_name") + " " + rs.getString("last_name"));
                map.put("idType", rs.getString("id_type"));
                map.put("idNumber", rs.getString("id_number"));
                map.put("status", rs.getString("verification_status"));
                list.add(map);
            }
        }
        ResponseUtil.sendSuccess(response, "KYC records retrieved.", list);
    }

    private void getLoans(HttpServletResponse response) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT l.*, c.first_name, c.last_name FROM loan_applications l JOIN customers c ON l.customer_id = c.customer_id";
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("applicationId", rs.getLong("application_id"));
                map.put("customerName", rs.getString("first_name") + " " + rs.getString("last_name"));
                map.put("loanType", rs.getString("loan_type"));
                map.put("requestedAmount", rs.getBigDecimal("requested_amount"));
                map.put("status", rs.getString("status"));
                list.add(map);
            }
        }
        ResponseUtil.sendSuccess(response, "Loan applications retrieved.", list);
    }

    private void getEmployees(HttpServletResponse response) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT e.*, b.branch_name FROM employees e JOIN branches b ON e.branch_id = b.branch_id";
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("employeeId", rs.getLong("employee_id"));
                map.put("employeeCode", rs.getString("employee_code"));
                map.put("fullName", rs.getString("first_name") + " " + rs.getString("last_name"));
                map.put("designation", rs.getString("designation"));
                map.put("branchName", rs.getString("branch_name"));
                list.add(map);
            }
        }
        ResponseUtil.sendSuccess(response, "Employee directory retrieved.", list);
    }

    private void getMakerCheckerQueue(HttpServletResponse response) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT * FROM admin_approvals ORDER BY created_at DESC";
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("approvalId", rs.getLong("approval_id"));
                map.put("operationType", rs.getString("operation_type"));
                map.put("referenceId", rs.getLong("reference_id"));
                map.put("status", rs.getString("status"));
                list.add(map);
            }
        }
        ResponseUtil.sendSuccess(response, "Maker-checker queue retrieved.", list);
    }

    private void getFinancialReportData(HttpServletResponse response) throws Exception {
        Map<String, Object> report = new HashMap<>();
        report.put("reportTitle", "SK Public Service Bank of India Master Audit Report");
        report.put("generatedAt", System.currentTimeMillis());
        ResponseUtil.sendSuccess(response, "Financial report generated.", report);
    }

    private void updateUserFreezeStatus(long userId, boolean freeze) throws Exception {
        String sql = "UPDATE users SET is_frozen = ? WHERE user_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setBoolean(1, freeze);
            stmt.setLong(2, userId);
            stmt.executeUpdate();
        }
    }

    private void updateUserBlockStatus(long userId, boolean block) throws Exception {
        String sql = "UPDATE users SET is_active = ? WHERE user_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setBoolean(1, !block); // block = true means is_active = 0
            stmt.setLong(2, userId);
            stmt.executeUpdate();
        }
    }

    private void processMakerCheckerAction(long approvalId, String action) throws Exception {
        String sql = "UPDATE admin_approvals SET status = ? WHERE approval_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, "APPROVE".equalsIgnoreCase(action) ? "APPROVED" : "REJECTED");
            stmt.setLong(2, approvalId);
            stmt.executeUpdate();
        }
    }
}
