package com.skpublicservicebankofindia;

import com.skpublicservicebankofindia.config.DBConfig;
import org.junit.jupiter.api.Test;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

import static org.junit.jupiter.api.Assertions.assertNotNull;

public class DatabaseVerificationTest {

    @Test
    public void testDatabaseRecords() {
        System.out.println("=================================================");
        System.out.println("VERIFYING DATABASE CUSTOMERS & BANK ACCOUNTS...");
        System.out.println("=================================================");

        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement()) {

            assertNotNull(conn, "Database connection should not be null.");

            System.out.println("DB Connection Class: " + conn.getClass().getName());

            // 1. Check Users Table
            try (ResultSet rs = stmt.executeQuery("SELECT user_id, username, email, mobile, user_type, is_active FROM users")) {
                System.out.println("--- USERS IN DATABASE ---");
                while (rs.next()) {
                    System.out.println("User ID: " + rs.getLong("user_id") +
                            " | Username: " + rs.getString("username") +
                            " | Email: " + rs.getString("email") +
                            " | Mobile: " + rs.getString("mobile") +
                            " | Type: " + rs.getString("user_type"));
                }
            }

            // 2. Check Customers Table
            try (ResultSet rs = stmt.executeQuery("SELECT customer_id, user_id, customer_number, first_name, last_name, kyc_status FROM customers")) {
                System.out.println("--- CUSTOMERS IN DATABASE ---");
                while (rs.next()) {
                    System.out.println("Customer ID: " + rs.getLong("customer_id") +
                            " | Customer Number: " + rs.getString("customer_number") +
                            " | Name: " + rs.getString("first_name") + " " + rs.getString("last_name") +
                            " | KYC: " + rs.getString("kyc_status"));
                }
            }

            // 3. Check Bank Accounts Table
            try (ResultSet rs = stmt.executeQuery("SELECT account_id, account_number, customer_id, available_balance, status FROM bank_accounts")) {
                System.out.println("--- BANK ACCOUNTS IN DATABASE ---");
                while (rs.next()) {
                    System.out.println("Account ID: " + rs.getLong("account_id") +
                            " | Account Number: " + rs.getString("account_number") +
                            " | Customer ID: " + rs.getLong("customer_id") +
                            " | Balance: ₹ " + rs.getBigDecimal("available_balance") +
                            " | Status: " + rs.getString("status"));
                }
            }

            System.out.println("=================================================");
            System.out.println("DATABASE VERIFICATION COMPLETE!");
            System.out.println("=================================================");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
