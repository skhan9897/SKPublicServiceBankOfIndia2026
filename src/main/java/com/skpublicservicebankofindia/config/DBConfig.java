package com.skpublicservicebankofindia.config;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

public class DBConfig {
    private static volatile HikariDataSource dataSource;
    private static final String MYSQL_SERVER_URL = "jdbc:mysql://localhost:3306/?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC&characterEncoding=UTF-8";
    private static final String MYSQL_DB_URL = "jdbc:mysql://localhost:3306/sk_public_service_bank?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC&characterEncoding=UTF-8";
    private static String getH2FallbackUrl() {
        java.io.File dir = new java.io.File(System.getProperty("user.home"), ".skpsbi_db");
        if (!dir.exists()) dir.mkdirs();
        java.io.File dbFile = new java.io.File(dir, "sk_public_service_bank_h2");
        return "jdbc:h2:file:" + dbFile.getAbsolutePath().replace("\\", "/") + ";MODE=MySQL;DATABASE_TO_LOWER=TRUE;AUTO_SERVER=TRUE;CASE_INSENSITIVE_IDENTIFIERS=TRUE";
    }
    
    private static String dbUser = "root";
    private static String workingPassword = "Sajid@9897";
    private static boolean useH2Fallback = false;

    private static final String[] PRIORITY_PASSWORDS = new String[] {
        "Sajid@9897", "123456", "12345", "root", "rootpassword", "admin", "", "password", "1234", "12345678", "Sajid@123"
    };

    public static synchronized Connection getConnection() throws SQLException {
        ensureDatabaseInitialized();

        if (useH2Fallback) {
            try {
                Class.forName("org.h2.Driver");
                return DriverManager.getConnection(getH2FallbackUrl(), "sa", "");
            } catch (Exception e) {
                throw new SQLException("H2 Fallback Database connection failed: " + e.getMessage(), e);
            }
        }

        if (dataSource != null && !dataSource.isClosed()) {
            try {
                return dataSource.getConnection();
            } catch (SQLException ignored) {}
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            HikariConfig config = new HikariConfig();
            config.setJdbcUrl(MYSQL_DB_URL);
            config.setUsername(dbUser);
            config.setPassword(workingPassword != null ? workingPassword : "Sajid@9897");
            config.setMaximumPoolSize(15);
            config.setMinimumIdle(2);
            config.setIdleTimeout(30000);
            config.setConnectionTimeout(5000);
            config.setAutoCommit(true);

            dataSource = new HikariDataSource(config);
            return dataSource.getConnection();
        } catch (Exception e) {
            System.err.println("HikariCP initialization failed, using Direct DriverManager fallback: " + e.getMessage());
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(MYSQL_DB_URL, dbUser, workingPassword != null ? workingPassword : "Sajid@9897");
        } catch (Exception e) {
            System.err.println("MySQL connection failed, switching to embedded H2 Database Engine: " + e.getMessage());
            useH2Fallback = true;
            try {
                Class.forName("org.h2.Driver");
                return DriverManager.getConnection(getH2FallbackUrl(), "sa", "");
            } catch (Exception ex) {
                throw new SQLException("Fail-safe database connection failed: " + ex.getMessage(), ex);
            }
        }
    }

    private static synchronized void ensureDatabaseInitialized() {
        if (workingPassword != null && !workingPassword.isEmpty()) return;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            useH2Fallback = true;
            return;
        }

        String envPass = System.getenv("DB_PASSWORD");
        if (envPass != null && !envPass.trim().isEmpty()) {
            workingPassword = envPass;
            createMySQLDatabase(workingPassword);
            return;
        }

        for (String pass : PRIORITY_PASSWORDS) {
            try (Connection conn = DriverManager.getConnection(MYSQL_SERVER_URL, dbUser, pass)) {
                if (conn != null && !conn.isClosed()) {
                    workingPassword = pass;
                    System.out.println("DBConfig: Authenticated MySQL root with password: '" + pass + "'");
                    createMySQLDatabase(workingPassword);
                    return;
                }
            } catch (SQLException ignored) {}
        }

        workingPassword = "Sajid@9897";
    }

    private static void createMySQLDatabase(String password) {
        try (Connection conn = DriverManager.getConnection(MYSQL_SERVER_URL, dbUser, password);
             Statement stmt = conn.createStatement()) {
            stmt.executeUpdate("CREATE DATABASE IF NOT EXISTS sk_public_service_bank CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;");
        } catch (SQLException e) {
            System.err.println("DBConfig: MySQL database creation notice: " + e.getMessage());
        }
    }

    public static synchronized void closeDataSource() {
        if (dataSource != null && !dataSource.isClosed()) {
            dataSource.close();
            dataSource = null;
        }
    }
}
