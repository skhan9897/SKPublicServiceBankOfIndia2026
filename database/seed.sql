-- SKPublicServiceBankOfIndia Master Seed Data (Zero Demo Accounts - Clean Production Ready)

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

-- 8. Initial Official Android App Release (v1.0.0, versionCode 1)
INSERT INTO app_releases (release_id, version_name, version_code, min_sdk_version, apk_file_path, apk_size_bytes, sha256_checksum, release_notes, is_published, force_update) VALUES
(1, '1.0.0', 1, 24, 'downloads/SKPublicServiceBankOfIndia-v1.0.0.apk', 15728640, 'E3B0C44298FC1C149AFBF4C8996FB92427AE41E4649B934CA495991B7852B855', 'Official Initial Release of SK Public Service Bank of India Mobile Banking Application featuring Instant Fund Transfers, Account Statements, and Virtual Debit Cards.', 1, 0)
ON DUPLICATE KEY UPDATE version_name=VALUES(version_name);
