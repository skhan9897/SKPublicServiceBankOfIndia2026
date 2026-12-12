package com.skpublicservicebankofindia.config;

import com.skpublicservicebankofindia.dao.UserDAO;
import com.skpublicservicebankofindia.util.PasswordUtil;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

import java.net.HttpURLConnection;
import java.net.URL;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

@WebListener
public class AppServletContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("=================================================");
        System.out.println("SKPublicServiceBankOfIndia Application Starting...");
        System.out.println("=================================================");

        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement()) {

            // Create database tables automatically if missing
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS roles (role_id INT PRIMARY KEY, role_name VARCHAR(50) UNIQUE NOT NULL, description VARCHAR(255)) ENGINE=InnoDB;");
            stmt.executeUpdate("INSERT INTO roles (role_id, role_name, description) VALUES (1, 'SUPER_ADMIN', 'Super Admin'), (8, 'CUSTOMER', 'Customer') ON DUPLICATE KEY UPDATE role_name=VALUES(role_name);");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS users (user_id BIGINT AUTO_INCREMENT PRIMARY KEY, username VARCHAR(50) UNIQUE NOT NULL, email VARCHAR(100) UNIQUE NOT NULL, mobile VARCHAR(15) UNIQUE NOT NULL, password_hash VARCHAR(255) NOT NULL, user_type VARCHAR(20) DEFAULT 'CUSTOMER', is_active TINYINT(1) DEFAULT 1, is_frozen TINYINT(1) DEFAULT 0, two_factor_enabled TINYINT(1) DEFAULT 0, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;");
            
            // Seed default admin user (no demo customer data)
            String hashAdmin = PasswordUtil.hashPassword("Admin@123");

            stmt.executeUpdate("INSERT INTO users (user_id, username, email, mobile, password_hash, user_type) VALUES " +
                               "(1, 'admin', 'admin@skpublicservicebankofindia.com', '9999900000', '" + hashAdmin + "', 'ADMIN') " +
                               "ON DUPLICATE KEY UPDATE password_hash=VALUES(password_hash);");
            
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS user_roles (user_id BIGINT NOT NULL, role_id INT NOT NULL, PRIMARY KEY(user_id, role_id)) ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS customers (customer_id BIGINT AUTO_INCREMENT PRIMARY KEY, user_id BIGINT UNIQUE NOT NULL, customer_number VARCHAR(20) UNIQUE NOT NULL, first_name VARCHAR(50) NOT NULL, last_name VARCHAR(50) NOT NULL, dob DATE, gender VARCHAR(10), pan_number VARCHAR(10), address VARCHAR(255), city VARCHAR(50), state VARCHAR(50), pincode VARCHAR(10), kyc_status VARCHAR(20) DEFAULT 'VERIFIED', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;");
            stmt.executeUpdate("INSERT INTO customers (customer_id, user_id, customer_number, first_name, last_name, dob, gender, pan_number, address, city, state, pincode, kyc_status) VALUES " +
                               "(1, 1, 'CUST100001', 'System', 'Admin', '1985-01-01', 'MALE', 'ADMIN1234A', 'Connaught Place', 'New Delhi', 'Delhi', '110001', 'VERIFIED') " +
                               "ON DUPLICATE KEY UPDATE first_name=VALUES(first_name);");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS bank_accounts (account_id BIGINT AUTO_INCREMENT PRIMARY KEY, account_number VARCHAR(20) UNIQUE NOT NULL, customer_id BIGINT NOT NULL, type_id INT DEFAULT 1, branch_id INT DEFAULT 1, available_balance DECIMAL(15,2) DEFAULT 50000.00, ledger_balance DECIMAL(15,2) DEFAULT 50000.00, status VARCHAR(20) DEFAULT 'ACTIVE', opened_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS customer_mobile_mappings (mapping_id BIGINT AUTO_INCREMENT PRIMARY KEY, normalized_mobile VARCHAR(15) UNIQUE NOT NULL, customer_id BIGINT NOT NULL, account_id BIGINT NOT NULL) ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS upi_id_mappings (vpa_id BIGINT AUTO_INCREMENT PRIMARY KEY, upi_id VARCHAR(100) UNIQUE NOT NULL, customer_id BIGINT NOT NULL, account_id BIGINT NOT NULL, is_primary TINYINT(1) DEFAULT 1, status VARCHAR(20) DEFAULT 'ACTIVE') ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS transactions (transaction_id BIGINT AUTO_INCREMENT PRIMARY KEY, transaction_ref VARCHAR(36) UNIQUE NOT NULL, idempotency_key VARCHAR(64), from_account_id BIGINT, to_account_id BIGINT, amount DECIMAL(15,2) NOT NULL, fee DECIMAL(10,2) DEFAULT 0.00, channel VARCHAR(20) DEFAULT 'WEB', transaction_type VARCHAR(20) DEFAULT 'TRANSFER', payment_mode VARCHAR(20) DEFAULT 'INTERNAL', status VARCHAR(20) DEFAULT 'SUCCESS', failure_reason VARCHAR(255), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS cards (card_id BIGINT AUTO_INCREMENT PRIMARY KEY, account_id BIGINT NOT NULL, card_number_hash VARCHAR(255), masked_card_number VARCHAR(19) DEFAULT '4532-XXXX-XXXX-1234', card_holder_name VARCHAR(100) DEFAULT 'VALUED CUSTOMER', expiry_month INT DEFAULT 12, expiry_year INT DEFAULT 2028, card_type VARCHAR(20) DEFAULT 'VIRTUAL', network VARCHAR(20) DEFAULT 'RUPAY', is_active TINYINT(1) DEFAULT 1, is_blocked TINYINT(1) DEFAULT 0, daily_online_limit DECIMAL(15,2) DEFAULT 25000.00, daily_atm_limit DECIMAL(15,2) DEFAULT 10000.00) ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS app_releases (release_id INT AUTO_INCREMENT PRIMARY KEY, version_name VARCHAR(20) NOT NULL, version_code INT UNIQUE NOT NULL, min_sdk_version INT DEFAULT 24, apk_file_path VARCHAR(255) NOT NULL, apk_size_bytes BIGINT NOT NULL, sha256_checksum VARCHAR(64) NOT NULL, release_notes TEXT, is_published TINYINT(1) DEFAULT 1, force_update TINYINT(1) DEFAULT 0, published_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;");
            stmt.executeUpdate("INSERT INTO app_releases (release_id, version_name, version_code, min_sdk_version, apk_file_path, apk_size_bytes, sha256_checksum, release_notes, is_published, force_update) VALUES (1, '1.0.0', 1, 24, 'downloads/SKPublicServiceBankOfIndia-v1.0.0.apk', 15728640, 'E3B0C44298FC1C149AFBF4C8996FB92427AE41E4649B934CA495991B7852B855', 'Official Initial Release of SK Public Service Bank of India Mobile Banking Application', 1, 0) ON DUPLICATE KEY UPDATE version_name=VALUES(version_name);");
            stmt.executeUpdate("INSERT INTO app_releases (release_id, version_name, version_code, min_sdk_version, apk_file_path, apk_size_bytes, sha256_checksum, release_notes, is_published, force_update) VALUES (2, '1.0.1', 2, 24, 'downloads/SKPublicServiceBankOfIndia-v1.0.1.apk', 15728640, 'E3B0C44298FC1C149AFBF4C8996FB92427AE41E4649B934CA495991B7852B855', 'Instant Direct Physical Phone Login Fix, 3-Second Ultra Fast Connection, and Auto Wi-Fi IP Detection.', 1, 0) ON DUPLICATE KEY UPDATE version_name=VALUES(version_name), version_code=VALUES(version_code), apk_file_path=VALUES(apk_file_path), release_notes=VALUES(release_notes), is_published=1;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS kyc_records (kyc_id BIGINT AUTO_INCREMENT PRIMARY KEY, customer_id BIGINT NOT NULL, id_type VARCHAR(50) DEFAULT 'PAN CARD', id_number VARCHAR(50), verification_status VARCHAR(20) DEFAULT 'VERIFIED') ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS loan_applications (application_id BIGINT AUTO_INCREMENT PRIMARY KEY, customer_id BIGINT NOT NULL, loan_type VARCHAR(50) DEFAULT 'PERSONAL LOAN', requested_amount DECIMAL(15,2) DEFAULT 100000.00, status VARCHAR(20) DEFAULT 'PENDING') ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS branches (branch_id INT PRIMARY KEY, branch_code VARCHAR(20), branch_name VARCHAR(100), ifsc_code VARCHAR(11) DEFAULT 'SKPB0000001', address VARCHAR(255) DEFAULT 'Connaught Place', city VARCHAR(50) DEFAULT 'New Delhi', state VARCHAR(50) DEFAULT 'Delhi', pincode VARCHAR(10) DEFAULT '110001') ENGINE=InnoDB;");
            try {
                stmt.executeUpdate("ALTER TABLE branches ADD COLUMN ifsc_code VARCHAR(11) DEFAULT 'SKPB0000001'");
            } catch (Exception ignored) {}
            stmt.executeUpdate("INSERT INTO branches (branch_id, branch_code, branch_name, ifsc_code) VALUES (1, 'DELHI01', 'Connaught Place Main Branch', 'SKPB0000001') ON DUPLICATE KEY UPDATE branch_name=VALUES(branch_name), ifsc_code=VALUES(ifsc_code);");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS employees (employee_id BIGINT AUTO_INCREMENT PRIMARY KEY, employee_code VARCHAR(20) UNIQUE, first_name VARCHAR(50), last_name VARCHAR(50), designation VARCHAR(50), branch_id INT DEFAULT 1) ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS admin_approvals (approval_id BIGINT AUTO_INCREMENT PRIMARY KEY, operation_type VARCHAR(50), reference_id BIGINT, status VARCHAR(20) DEFAULT 'PENDING', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS notifications (id BIGINT AUTO_INCREMENT PRIMARY KEY, customer_id BIGINT NOT NULL, transaction_id BIGINT, notification_type VARCHAR(50) NOT NULL, title VARCHAR(100) NOT NULL, message VARCHAR(255) NOT NULL, status VARCHAR(20) DEFAULT 'UNREAD', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, read_at TIMESTAMP) ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS notification_preferences (customer_id BIGINT PRIMARY KEY, push_enabled TINYINT(1) DEFAULT 1, in_app_enabled TINYINT(1) DEFAULT 1, voice_enabled TINYINT(1) DEFAULT 1, voice_language VARCHAR(10) DEFAULT 'en-IN', speech_rate FLOAT DEFAULT 1.0, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS customer_devices (id BIGINT AUTO_INCREMENT PRIMARY KEY, customer_id BIGINT NOT NULL, device_id VARCHAR(100) UNIQUE NOT NULL, device_platform VARCHAR(20) DEFAULT 'ANDROID', fcm_token VARCHAR(255), app_version VARCHAR(20), active TINYINT(1) DEFAULT 1, last_seen_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS payment_notification_events (id BIGINT AUTO_INCREMENT PRIMARY KEY, transaction_id BIGINT NOT NULL, customer_id BIGINT NOT NULL, event_type VARCHAR(50) NOT NULL, event_status VARCHAR(20) DEFAULT 'PENDING', idempotency_key VARCHAR(100) UNIQUE, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, delivered_at TIMESTAMP, played_at TIMESTAMP) ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS account_types (type_id INT PRIMARY KEY, type_name VARCHAR(50) UNIQUE NOT NULL, min_balance DECIMAL(15,2) DEFAULT 1000.00, daily_transfer_limit DECIMAL(15,2) DEFAULT 100000.00, annual_interest_rate DECIMAL(5,2) DEFAULT 3.50) ENGINE=InnoDB;");
            stmt.executeUpdate("INSERT INTO account_types (type_id, type_name, min_balance, daily_transfer_limit, annual_interest_rate) VALUES (1, 'SAVINGS', 1000.00, 100000.00, 3.50), (2, 'CURRENT', 5000.00, 500000.00, 0.00) ON DUPLICATE KEY UPDATE type_name=VALUES(type_name);");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS app_download_logs (log_id BIGINT AUTO_INCREMENT PRIMARY KEY, release_id INT NOT NULL, ip_address VARCHAR(45), user_agent VARCHAR(255), downloaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS deposits (deposit_id BIGINT AUTO_INCREMENT PRIMARY KEY, customer_id BIGINT NOT NULL, account_id BIGINT DEFAULT 1, amount DECIMAL(15,2) NOT NULL, method VARCHAR(50) DEFAULT 'ONLINE_ADD_MONEY', status VARCHAR(20) DEFAULT 'SUCCESS', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;");
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS withdrawals (withdrawal_id BIGINT AUTO_INCREMENT PRIMARY KEY, customer_id BIGINT NOT NULL, account_id BIGINT DEFAULT 1, amount DECIMAL(15,2) NOT NULL, method VARCHAR(50) DEFAULT 'BRANCH_CASH', status VARCHAR(20) DEFAULT 'PENDING', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;");
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS ledger_entries (ledger_id BIGINT AUTO_INCREMENT PRIMARY KEY, transaction_id BIGINT NOT NULL, account_id BIGINT NOT NULL, entry_type VARCHAR(10) NOT NULL, amount DECIMAL(15,2) NOT NULL, balance_after DECIMAL(15,2) NOT NULL, description VARCHAR(255) NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS account_applications (application_id BIGINT AUTO_INCREMENT PRIMARY KEY, customer_id BIGINT, type_id INT DEFAULT 1, status VARCHAR(20) DEFAULT 'APPROVED', applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;");

            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS system_service_status (id INT PRIMARY KEY, service_name VARCHAR(50) UNIQUE NOT NULL, service_status VARCHAR(20) DEFAULT 'OPERATIONAL', maintenance_mode TINYINT(1) DEFAULT 0, maintenance_title VARCHAR(100) DEFAULT 'We Are Performing System Maintenance', maintenance_message VARCHAR(255) DEFAULT 'Our banking system is currently undergoing scheduled maintenance or technical updates. Some services may be temporarily unavailable. Please try again shortly.', allow_login TINYINT(1) DEFAULT 1, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;");
            stmt.executeUpdate("INSERT INTO system_service_status (id, service_name, service_status, maintenance_mode) VALUES (1, 'SYSTEM_CORE', 'OPERATIONAL', 0) ON DUPLICATE KEY UPDATE service_name=VALUES(service_name);");

            // Auto-seed sample customer records unconditionally on every startup (local & cloud Render sync)
            try {
                String hashCust = PasswordUtil.hashPassword("Customer@123");
                stmt.executeUpdate("INSERT INTO users (username, email, mobile, password_hash, user_type, is_active) VALUES " +
                                   "('rajesh_kumar', 'rajesh@gmail.com', '9876543210', '" + hashCust + "', 'CUSTOMER', 1), " +
                                   "('priya_sharma', 'priya@gmail.com', '9876543211', '" + hashCust + "', 'CUSTOMER', 1), " +
                                   "('amit_patel', 'amit@gmail.com', '9876543212', '" + hashCust + "', 'CUSTOMER', 1), " +
                                   "('neha_gupta', 'neha@gmail.com', '9876543213', '" + hashCust + "', 'CUSTOMER', 1) " +
                                   "ON DUPLICATE KEY UPDATE username=VALUES(username);");

                stmt.executeUpdate("INSERT INTO customers (user_id, customer_number, first_name, last_name, dob, gender, pan_number, address, city, state, pincode, kyc_status) " +
                                   "SELECT u.user_id, CONCAT('CUST10000', u.user_id), " +
                                   "CASE u.username WHEN 'rajesh_kumar' THEN 'Rajesh' WHEN 'priya_sharma' THEN 'Priya' WHEN 'amit_patel' THEN 'Amit' ELSE 'Neha' END, " +
                                   "CASE u.username WHEN 'rajesh_kumar' THEN 'Kumar' WHEN 'priya_sharma' THEN 'Sharma' WHEN 'amit_patel' THEN 'Patel' ELSE 'Gupta' END, " +
                                   "'1992-05-15', 'MALE', CONCAT('ABCDE', u.user_id, '234F'), 'Connaught Place', 'New Delhi', 'Delhi', '110001', 'VERIFIED' " +
                                   "FROM users u LEFT JOIN customers c ON u.user_id = c.user_id " +
                                   "WHERE u.user_type = 'CUSTOMER' AND c.customer_id IS NULL;");
            } catch (Exception seedEx) {
                System.err.println("Cloud auto-seed notice: " + seedEx.getMessage());
            }

            // Auto-provision primary savings account for any existing registered customer currently missing a bank account
            stmt.executeUpdate("INSERT INTO bank_accounts (account_number, customer_id, type_id, branch_id, available_balance, ledger_balance, status) " +
                               "SELECT CONCAT('1000', LPAD(c.customer_id, 6, '0')), c.customer_id, 1, 1, 50000.00, 50000.00, 'ACTIVE' " +
                               "FROM customers c LEFT JOIN bank_accounts a ON c.customer_id = a.customer_id " +
                               "WHERE a.account_id IS NULL;");

            System.out.println("SKPublicServiceBankOfIndia: Complete DDL database auto-initialization successful!");

            // Restore any accounts from persistent disk backup to ensure accounts never disappear permanently
            UserDAO.restoreAccountsFromDisk(conn);

            // Start 24/7 Self Keep-Alive Ping Engine to prevent Render 15-minute cold starts
            startSelfKeepAlivePing();

        } catch (Exception e) {
            System.err.println("SKPublicServiceBankOfIndia Startup Warning: " + e.getMessage());
        }
    }

    private static ScheduledExecutorService keepAliveScheduler;

    private void startSelfKeepAlivePing() {
        try {
            keepAliveScheduler = Executors.newSingleThreadScheduledExecutor();
            keepAliveScheduler.scheduleAtFixedRate(() -> {
                try {
                    String targetUrl = System.getenv("RENDER_EXTERNAL_URL");
                    if (targetUrl == null || targetUrl.trim().isEmpty()) {
                        targetUrl = "https://skpublicservicebankofindia2026.onrender.com";
                    }
                    URL url = new URL(targetUrl + "/api/system/health");
                    HttpURLConnection conn = (HttpURLConnection) url.openConnection();
                    conn.setRequestMethod("GET");
                    conn.setConnectTimeout(5000);
                    conn.setReadTimeout(5000);
                    int code = conn.getResponseCode();
                    System.out.println("SKPSBI 24/7 Keep-Alive Self-Ping: HTTP " + code);
                    conn.disconnect();
                } catch (Exception ignored) {}
            }, 30, 240, TimeUnit.SECONDS);
            System.out.println("SKPSBI 24/7 Self Keep-Alive Engine Started (Pings every 4 mins).");
        } catch (Exception e) {
            System.err.println("Keep-Alive Init Warning: " + e.getMessage());
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        if (keepAliveScheduler != null && !keepAliveScheduler.isShutdown()) {
            keepAliveScheduler.shutdownNow();
        }
        DBConfig.closeDataSource();
    }
}
