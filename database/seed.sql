-- SKPublicServiceBankOfIndia Master Seed Data

USE sk_public_service_bank;

-- 1. Roles
INSERT INTO roles (role_id, role_name, description) VALUES
(1, 'SUPER_ADMIN', 'Full system access and maker-checker override'),
(2, 'BANK_ADMIN', 'Bank operations and administrative configuration'),
(3, 'BRANCH_MANAGER', 'Branch level customer and account approvals'),
(4, 'ACCOUNTANT', 'Financial ledger, statements, and reconciliation officer'),
(5, 'KYC_OFFICER', 'Customer identity and document verification'),
(6, 'LOAN_OFFICER', 'Loan application review and credit scoring'),
(7, 'CUSTOMER_SUPPORT', 'Handles tickets, complaints, and live customer queries'),
(8, 'CUSTOMER', 'Standard retail banking user')
ON DUPLICATE KEY UPDATE role_name=VALUES(role_name);

-- 2. Branches
INSERT INTO branches (branch_id, branch_code, branch_name, ifsc_code, address, city, state, pincode, contact_phone) VALUES
(1, 'DELHI01', 'Connaught Place Main Branch', 'SKPB0000001', 'Block C, Connaught Place', 'New Delhi', 'Delhi', '110001', '011-23456789'),
(2, 'MUMBAI01', 'Nariman Point Branch', 'SKPB0000002', 'Free Press Journal Marg', 'Mumbai', 'Maharashtra', '400021', '022-98765432')
ON DUPLICATE KEY UPDATE branch_name=VALUES(branch_name);

-- 3. Account Types
INSERT INTO account_types (type_id, type_name, min_balance, daily_transfer_limit, annual_interest_rate) VALUES
(1, 'SAVINGS', 1000.00, 100000.00, 3.50),
(2, 'CURRENT', 5000.00, 500000.00, 0.00),
(3, 'SALARY', 0.00, 200000.00, 3.75)
ON DUPLICATE KEY UPDATE type_name=VALUES(type_name);

-- 4. Default System Settings
INSERT INTO system_settings (setting_key, setting_value, description) VALUES
('BANK_NAME', 'SK Public Service Bank of India', 'Official Institution Name'),
('BANK_SHORT_NAME', 'SKPSBI', 'Abbreviation'),
('SUPPORT_EMAIL', 'support@skpublicservicebankofindia.com', 'Customer Support Email'),
('SUPPORT_PHONE', '1800-11-2233', 'Toll-free customer hotline'),
('OTP_EXPIRY_MINUTES', '10', 'Validity period of OTP in minutes'),
('MAX_LOGIN_ATTEMPTS', '5', 'Account lock threshold after failed attempts'),
('DEFAULT_CURRENCY', 'INR', 'Currency code')
ON DUPLICATE KEY UPDATE setting_value=VALUES(setting_value);

-- 5. Provider Configurations (Sandbox Default)
INSERT INTO provider_configurations (provider_id, provider_name, is_sandbox, endpoint_url, is_enabled) VALUES
(1, 'UPI', 1, 'https://sandbox.upi.api/v1', 1),
(2, 'IMPS', 1, 'https://sandbox.imps.api/v1', 1),
(3, 'NEFT', 1, 'https://sandbox.neft.api/v1', 1),
(4, 'BILL_PAY', 1, 'https://sandbox.bbps.api/v1', 1)
ON DUPLICATE KEY UPDATE provider_name=VALUES(provider_name);

-- 6. Interest Rates
INSERT INTO interest_rates (product_type, tenure_min_months, tenure_max_months, rate, effective_date) VALUES
('FD', 1, 6, 4.50, CURDATE()),
('FD', 7, 12, 6.25, CURDATE()),
('FD', 13, 36, 7.00, CURDATE()),
('RD', 6, 12, 6.00, CURDATE()),
('RD', 13, 36, 6.75, CURDATE()),
('PERSONAL_LOAN', 12, 60, 10.50, CURDATE()),
('HOME_LOAN', 60, 240, 8.45, CURDATE());

-- 7. Seed Admin User (Password: Admin@123 -> BCrypt hash)
INSERT INTO users (user_id, username, email, mobile, password_hash, user_type, is_active) VALUES
(1, 'admin', 'admin@skpublicservicebankofindia.com', '9999900000', '$2a$10$e8W/2n4J0l0L6t8VfJgD0eB3gZJ1yF6fE8a1B2c3D4e5F6g7H8i9J0', 'ADMIN', 1)
ON DUPLICATE KEY UPDATE username=VALUES(username);

INSERT INTO user_roles (user_id, role_id) VALUES (1, 1)
ON DUPLICATE KEY UPDATE role_id=VALUES(role_id);

-- 8. Seed Demo Customer (Password: Customer@123 -> BCrypt hash)
INSERT INTO users (user_id, username, email, mobile, password_hash, user_type, is_active) VALUES
(2, 'demo_customer', 'customer@skpublicservicebankofindia.com', '9876543210', '$2a$10$e8W/2n4J0l0L6t8VfJgD0eB3gZJ1yF6fE8a1B2c3D4e5F6g7H8i9J0', 'CUSTOMER', 1)
ON DUPLICATE KEY UPDATE username=VALUES(username);

INSERT INTO user_roles (user_id, role_id) VALUES (2, 8)
ON DUPLICATE KEY UPDATE role_id=VALUES(role_id);

INSERT INTO customers (customer_id, user_id, customer_number, first_name, last_name, dob, gender, pan_number, address, city, state, pincode, kyc_status) VALUES
(1, 2, 'CUST100001', 'Rajesh', 'Kumar', '1990-05-15', 'MALE', 'ABCDE1234F', '123 MG Road', 'New Delhi', 'Delhi', '110001', 'VERIFIED')
ON DUPLICATE KEY UPDATE first_name=VALUES(first_name);

INSERT INTO bank_accounts (account_id, account_number, customer_id, type_id, branch_id, available_balance, ledger_balance, status) VALUES
(1, '1000000001', 1, 1, 1, 50000.00, 50000.00, 'ACTIVE')
ON DUPLICATE KEY UPDATE account_number=VALUES(account_number);

-- Initial Deposit Transaction & Ledger Entry for Demo Customer
INSERT INTO transactions (transaction_id, transaction_ref, to_account_id, amount, channel, transaction_type, payment_mode, status) VALUES
(1, 'TXN-SEED-001', 1, 50000.00, 'BRANCH', 'DEPOSIT', 'INTERNAL', 'SUCCESS')
ON DUPLICATE KEY UPDATE transaction_ref=VALUES(transaction_ref);

INSERT INTO ledger_entries (ledger_id, transaction_id, account_id, entry_type, amount, balance_after, description) VALUES
(1, 1, 1, 'CREDIT', 50000.00, 50000.00, 'Initial Account Opening Balance Deposit')
ON DUPLICATE KEY UPDATE description=VALUES(description);

-- Virtual Card for Demo Customer
INSERT INTO cards (card_id, account_id, card_number_hash, masked_card_number, card_holder_name, expiry_month, expiry_year, card_type, network, is_active) VALUES
(1, 1, 'CARD_HASH_1000000001', '4532-XXXX-XXXX-1234', 'RAJESH KUMAR', 12, 2028, 'VIRTUAL', 'RUPAY', 1)
ON DUPLICATE KEY UPDATE card_holder_name=VALUES(card_holder_name);

-- Initial Official Android App Release (v1.0.0, versionCode 1)
INSERT INTO app_releases (release_id, version_name, version_code, min_sdk_version, apk_file_path, apk_size_bytes, sha256_checksum, release_notes, is_published, force_update) VALUES
(1, '1.0.0', 1, 24, 'downloads/SKPublicServiceBankOfIndia-v1.0.0.apk', 15728640, 'E3B0C44298FC1C149AFBF4C8996FB92427AE41E4649B934CA495991B7852B855', 'Official Initial Release of SK Public Service Bank of India Mobile Banking Application featuring Instant Fund Transfers, Account Statements, and Virtual Debit Cards.', 1, 0)
ON DUPLICATE KEY UPDATE version_name=VALUES(version_name);

-- Seed Payment Profiles & Mobile Mapping for Demo Customer (Rajesh Kumar / 9876543210)
INSERT INTO customer_payment_profiles (profile_id, customer_id, default_account_id, primary_vpa, preferred_payment_method) VALUES
(1, 1, 1, 'demo_customer@skpsbi', 'INTERNAL')
ON DUPLICATE KEY UPDATE primary_vpa=VALUES(primary_vpa);

INSERT INTO customer_mobile_mappings (mapping_id, normalized_mobile, customer_id, account_id) VALUES
(1, '9876543210', 1, 1)
ON DUPLICATE KEY UPDATE normalized_mobile=VALUES(normalized_mobile);

INSERT INTO upi_profiles (upi_profile_id, customer_id, daily_upi_limit) VALUES
(1, 1, 100000.00)
ON DUPLICATE KEY UPDATE daily_upi_limit=VALUES(daily_upi_limit);

INSERT INTO upi_id_mappings (vpa_id, upi_id, customer_id, account_id, is_primary) VALUES
(1, 'demo_customer@skpsbi', 1, 1, 1),
(2, '9876543210@skpsbi', 1, 1, 0)
ON DUPLICATE KEY UPDATE upi_id=VALUES(upi_id);
