package com.skpublicservicebankofindia.dao;

import com.skpublicservicebankofindia.config.DBConfig;
import com.skpublicservicebankofindia.model.User;
import com.skpublicservicebankofindia.model.Customer;

import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.math.BigDecimal;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.StandardOpenOption;
import java.sql.*;
import java.util.List;
import java.util.Random;

public class UserDAO {

    public User findByUsername(String username) throws SQLException {
        if (username == null) return null;
        String trimmed = username.trim().toLowerCase();
        String normMob = username.replaceAll("[^0-9]", "");

        String sql = "SELECT * FROM users WHERE LOWER(username) = ? OR LOWER(email) = ? OR mobile = ? OR (LENGTH(?) >= 10 AND mobile LIKE ?)";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, trimmed);
            stmt.setString(2, trimmed);
            stmt.setString(3, username.trim());
            stmt.setString(4, normMob);
            stmt.setString(5, "%" + (normMob.length() >= 10 ? normMob.substring(normMob.length() - 10) : normMob) + "%");
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapUser(rs);
                }
            }
        }
        return null;
    }

    public User findByEmailOrMobile(String emailOrMobile) throws SQLException {
        return findByUsername(emailOrMobile);
    }

    public long createUserWithCustomer(User user, Customer customer, Connection conn) throws SQLException {
        String userSql = "INSERT INTO users (username, email, mobile, password_hash, user_type, is_active) VALUES (?, ?, ?, ?, ?, 1)";
        try (PreparedStatement stmt = conn.prepareStatement(userSql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setString(1, user.getUsername());
            stmt.setString(2, user.getEmail());
            stmt.setString(3, user.getMobile());
            stmt.setString(4, user.getPasswordHash());
            stmt.setString(5, user.getUserType() != null ? user.getUserType() : "CUSTOMER");
            stmt.executeUpdate();

            try (ResultSet rs = stmt.getGeneratedKeys()) {
                if (rs.next()) {
                    long userId = rs.getLong(1);
                    user.setUserId(userId);
                    
                    // Assign default role (Safeguarded)
                    try {
                        String roleSql = "INSERT INTO user_roles (user_id, role_id) VALUES (?, 8)";
                        try (PreparedStatement roleStmt = conn.prepareStatement(roleSql)) {
                            roleStmt.setLong(1, userId);
                            roleStmt.executeUpdate();
                        }
                    } catch (Exception roleEx) {
                        System.err.println("Role assignment warning: " + roleEx.getMessage());
                    }

                    // Create customer record
                    String custSql = "INSERT INTO customers (user_id, customer_number, first_name, last_name, dob, gender, pan_number, address, city, state, pincode, kyc_status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'VERIFIED')";
                    try (PreparedStatement custStmt = conn.prepareStatement(custSql, Statement.RETURN_GENERATED_KEYS)) {
                        custStmt.setLong(1, userId);
                        custStmt.setString(2, "CUST" + System.currentTimeMillis());
                        custStmt.setString(3, customer.getFirstName());
                        custStmt.setString(4, customer.getLastName());
                        custStmt.setDate(5, Date.valueOf(customer.getDob()));
                        custStmt.setString(6, customer.getGender() != null ? customer.getGender() : "OTHER");
                        custStmt.setString(7, customer.getPanNumber());
                        custStmt.setString(8, customer.getAddress());
                        custStmt.setString(9, customer.getCity());
                        custStmt.setString(10, customer.getState());
                        custStmt.setString(11, customer.getPincode());
                        custStmt.executeUpdate();
                        
                        long custId = 0;
                        try (ResultSet custRs = custStmt.getGeneratedKeys()) {
                            if (custRs.next()) {
                                custId = custRs.getLong(1);
                                customer.setCustomerId(custId);
                            }
                        }

                        // Auto-provision primary savings account with unique account number and ₹ 50,000 initial balance
                        String accNo = "1000" + String.format("%06d", (Math.abs(new Random().nextInt(900000)) + 100000));
                        String accSql = "INSERT INTO bank_accounts (account_number, customer_id, type_id, branch_id, available_balance, ledger_balance, status) VALUES (?, ?, 1, 1, 50000.00, 50000.00, 'ACTIVE')";
                        long accId = 0;
                        try (PreparedStatement accStmt = conn.prepareStatement(accSql, Statement.RETURN_GENERATED_KEYS)) {
                            accStmt.setString(1, accNo);
                            accStmt.setLong(2, custId);
                            accStmt.executeUpdate();
                            try (ResultSet accRs = accStmt.getGeneratedKeys()) {
                                if (accRs.next()) accId = accRs.getLong(1);
                            }
                        }

                        // Auto-provision mobile mapping & UPI VPA
                        if (user.getMobile() != null && accId > 0) {
                            String mobSql = "INSERT INTO customer_mobile_mappings (normalized_mobile, customer_id, account_id) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE account_id=VALUES(account_id)";
                            try (PreparedStatement mobStmt = conn.prepareStatement(mobSql)) {
                                String normMob = user.getMobile().replaceAll("[^0-9]", "");
                                if (normMob.length() > 10) normMob = normMob.substring(normMob.length() - 10);
                                mobStmt.setString(1, normMob);
                                mobStmt.setLong(2, custId);
                                mobStmt.setLong(3, accId);
                                mobStmt.executeUpdate();
                            }
                        }

                        if (user.getUsername() != null && accId > 0) {
                            String upiSql = "INSERT INTO upi_id_mappings (upi_id, customer_id, account_id, is_primary) VALUES (?, ?, ?, 1) ON DUPLICATE KEY UPDATE account_id=VALUES(account_id)";
                            try (PreparedStatement upiStmt = conn.prepareStatement(upiSql)) {
                                upiStmt.setString(1, user.getUsername().toLowerCase() + "@skpsbi");
                                upiStmt.setLong(2, custId);
                                upiStmt.setLong(3, accId);
                                upiStmt.executeUpdate();
                            }
                        }

                        // Permanent Disk Backup to prevent any data loss on server restart or container wipe
                        backupAccountToDisk(user.getUsername(), user.getEmail(), user.getMobile(), user.getPasswordHash(), customer.getFirstName(), customer.getLastName(), accNo, new BigDecimal("50000.00"));
                    }
                    return userId;
                }
            }
        }
        throw new SQLException("User creation failed, no ID obtained.");
    }

    public static synchronized void backupAccountToDisk(String username, String email, String mobile, String passwordHash, String firstName, String lastName, String accountNumber, BigDecimal balance) {
        try {
            File file = new File(System.getProperty("user.home"), ".skpsbi_accounts_backup.txt");
            String line = username + "|" + email + "|" + mobile + "|" + passwordHash + "|" + firstName + "|" + lastName + "|" + accountNumber + "|" + (balance != null ? balance.doubleValue() : 50000.00) + "\n";
            Files.write(file.toPath(), line.getBytes(StandardCharsets.UTF_8), StandardOpenOption.CREATE, StandardOpenOption.APPEND);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static synchronized void restoreAccountsFromDisk(Connection conn) {
        try {
            File file = new File(System.getProperty("user.home"), ".skpsbi_accounts_backup.txt");
            if (!file.exists()) return;
            List<String> lines = Files.readAllLines(file.toPath(), StandardCharsets.UTF_8);
            for (int i = 0; i < lines.size(); i++) {
                String l = lines.get(i);
                if (l == null || l.trim().isEmpty()) continue;
                String[] parts = l.split("\\|");
                if (parts.length < 8) continue;
                String username = parts[0];
                
                try (PreparedStatement check = conn.prepareStatement("SELECT user_id FROM users WHERE username = ?")) {
                    check.setString(1, username);
                    try (ResultSet rs = check.executeQuery()) {
                        if (rs.next()) continue; // already in DB
                    }
                }

                long userId = 0;
                String userSql = "INSERT INTO users (username, email, mobile, password_hash, user_type, is_active) VALUES (?, ?, ?, ?, 'CUSTOMER', 1)";
                try (PreparedStatement uStmt = conn.prepareStatement(userSql, Statement.RETURN_GENERATED_KEYS)) {
                    uStmt.setString(1, username);
                    uStmt.setString(2, parts[1]);
                    uStmt.setString(3, parts[2]);
                    uStmt.setString(4, parts[3]);
                    uStmt.executeUpdate();
                    try (ResultSet urs = uStmt.getGeneratedKeys()) {
                        if (urs.next()) userId = urs.getLong(1);
                    }
                }
                if (userId > 0) {
                    try (PreparedStatement rStmt = conn.prepareStatement("INSERT INTO user_roles (user_id, role_id) VALUES (?, 8) ON DUPLICATE KEY UPDATE role_id=role_id")) {
                        rStmt.setLong(1, userId);
                        rStmt.executeUpdate();
                    }
                    long custId = 0;
                    String custSql = "INSERT INTO customers (user_id, customer_number, first_name, last_name, dob, gender, pan_number, address, city, state, pincode, kyc_status) VALUES (?, ?, ?, ?, '1995-01-01', 'MALE', 'ABCDE1234F', 'Connaught Place', 'New Delhi', 'Delhi', '110001', 'VERIFIED')";
                    try (PreparedStatement cStmt = conn.prepareStatement(custSql, Statement.RETURN_GENERATED_KEYS)) {
                        cStmt.setLong(1, userId);
                        cStmt.setString(2, "CUST" + System.currentTimeMillis() + i);
                        cStmt.setString(3, parts[4]);
                        cStmt.setString(4, parts[5]);
                        cStmt.executeUpdate();
                        try (ResultSet crs = cStmt.getGeneratedKeys()) {
                            if (crs.next()) custId = crs.getLong(1);
                        }
                    }
                    if (custId > 0) {
                        BigDecimal bal = new BigDecimal(parts[7]);
                        long accId = 0;
                        String accSql = "INSERT INTO bank_accounts (account_number, customer_id, type_id, branch_id, available_balance, ledger_balance, status) VALUES (?, ?, 1, 1, ?, ?, 'ACTIVE')";
                        try (PreparedStatement aStmt = conn.prepareStatement(accSql, Statement.RETURN_GENERATED_KEYS)) {
                            aStmt.setString(1, parts[6]);
                            aStmt.setLong(2, custId);
                            aStmt.setBigDecimal(3, bal);
                            aStmt.setBigDecimal(4, bal);
                            aStmt.executeUpdate();
                            try (ResultSet ars = aStmt.getGeneratedKeys()) {
                                if (ars.next()) accId = ars.getLong(1);
                            }
                        }

                        // Restore Mobile Number Mapping & UPI VPA
                        String mob = parts[2];
                        if (mob != null && !mob.trim().isEmpty() && accId > 0) {
                            String normMob = mob.replaceAll("[^0-9]", "");
                            if (normMob.length() > 10) normMob = normMob.substring(normMob.length() - 10);
                            String mobSql = "INSERT INTO customer_mobile_mappings (normalized_mobile, customer_id, account_id) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE account_id=VALUES(account_id)";
                            try (PreparedStatement mStmt = conn.prepareStatement(mobSql)) {
                                mStmt.setString(1, normMob);
                                mStmt.setLong(2, custId);
                                mStmt.setLong(3, accId);
                                mStmt.executeUpdate();
                            }
                        }

                        if (username != null && accId > 0) {
                            String upiSql = "INSERT INTO upi_id_mappings (upi_id, customer_id, account_id, is_primary) VALUES (?, ?, ?, 1) ON DUPLICATE KEY UPDATE account_id=VALUES(account_id)";
                            try (PreparedStatement upiStmt = conn.prepareStatement(upiSql)) {
                                upiStmt.setString(1, username.toLowerCase() + "@skpsbi");
                                upiStmt.setLong(2, custId);
                                upiStmt.setLong(3, accId);
                                upiStmt.executeUpdate();
                            }
                        }
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public Customer getCustomerByUserId(long userId) throws SQLException {
        String sql = "SELECT * FROM customers WHERE user_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setLong(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Customer c = new Customer();
                    c.setCustomerId(rs.getLong("customer_id"));
                    c.setUserId(rs.getLong("user_id"));
                    c.setCustomerNumber(rs.getString("customer_number"));
                    c.setFirstName(rs.getString("first_name"));
                    c.setLastName(rs.getString("last_name"));
                    c.setDob(rs.getString("dob"));
                    c.setGender(rs.getString("gender"));
                    c.setPanNumber(rs.getString("pan_number"));
                    c.setAddress(rs.getString("address"));
                    c.setCity(rs.getString("city"));
                    c.setState(rs.getString("state"));
                    c.setPincode(rs.getString("pincode"));
                    c.setKycStatus(rs.getString("kyc_status"));
                    return c;
                }
            }
        }
        return null;
    }

    private User mapUser(ResultSet rs) throws SQLException {
        User u = new User();
        u.setUserId(rs.getLong("user_id"));
        u.setUsername(rs.getString("username"));
        u.setEmail(rs.getString("email"));
        u.setMobile(rs.getString("mobile"));
        u.setPasswordHash(rs.getString("password_hash"));
        u.setUserType(rs.getString("user_type"));
        u.setActive(rs.getBoolean("is_active"));
        u.setFrozen(rs.getBoolean("is_frozen"));
        u.setTwoFactorEnabled(rs.getBoolean("two_factor_enabled"));
        u.setCreatedAt(rs.getTimestamp("created_at"));
        return u;
    }
}
