-- SKPublicServiceBankOfIndia Master Database Schema
-- Compatible with MySQL 8.0+

CREATE DATABASE IF NOT EXISTS sk_public_service_bank CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sk_public_service_bank;

-- Disable Foreign Key checks during creation
SET FOREIGN_KEY_CHECKS = 0;

-- 1. Roles Table
CREATE TABLE IF NOT EXISTS roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE NOT NULL,
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 2. Permissions Table
CREATE TABLE IF NOT EXISTS permissions (
    permission_id INT AUTO_INCREMENT PRIMARY KEY,
    permission_name VARCHAR(100) UNIQUE NOT NULL,
    module_name VARCHAR(50) NOT NULL,
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 3. Role Permissions Mapping
CREATE TABLE IF NOT EXISTS role_permissions (
    role_id INT NOT NULL,
    permission_id INT NOT NULL,
    PRIMARY KEY (role_id, permission_id),
    FOREIGN KEY (role_id) REFERENCES roles(role_id) ON DELETE CASCADE,
    FOREIGN KEY (permission_id) REFERENCES permissions(permission_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 4. Users Table (Core Auth Table for both Customers and Employees)
CREATE TABLE IF NOT EXISTS users (
    user_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    mobile VARCHAR(15) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    user_type ENUM('CUSTOMER', 'EMPLOYEE', 'ADMIN') NOT NULL,
    is_active TINYINT(1) DEFAULT 1,
    is_frozen TINYINT(1) DEFAULT 0,
    two_factor_enabled TINYINT(1) DEFAULT 0,
    failed_login_attempts INT DEFAULT 0,
    locked_until TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_user_mobile (mobile),
    INDEX idx_user_email (email)
) ENGINE=InnoDB;

-- 5. User Roles Mapping
CREATE TABLE IF NOT EXISTS user_roles (
    user_id BIGINT NOT NULL,
    role_id INT NOT NULL,
    PRIMARY KEY (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (role_id) REFERENCES roles(role_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 6. Branches Table
CREATE TABLE IF NOT EXISTS branches (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_code VARCHAR(10) UNIQUE NOT NULL,
    branch_name VARCHAR(100) NOT NULL,
    ifsc_code VARCHAR(11) UNIQUE NOT NULL,
    address VARCHAR(255) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    pincode VARCHAR(10) NOT NULL,
    contact_phone VARCHAR(15),
    is_active TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 7. Customers Table
CREATE TABLE IF NOT EXISTS customers (
    customer_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNIQUE NOT NULL,
    customer_number VARCHAR(20) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dob DATE NOT NULL,
    gender ENUM('MALE', 'FEMALE', 'OTHER') NOT NULL,
    pan_number VARCHAR(10) UNIQUE,
    aadhaar_hash VARCHAR(255),
    address VARCHAR(255) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    pincode VARCHAR(10) NOT NULL,
    kyc_status ENUM('PENDING', 'VERIFIED', 'REJECTED') DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 8. Employees Table
CREATE TABLE IF NOT EXISTS employees (
    employee_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNIQUE NOT NULL,
    employee_code VARCHAR(20) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    branch_id INT NOT NULL,
    designation VARCHAR(50) NOT NULL,
    department VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
) ENGINE=InnoDB;

-- 9. Account Types Table
CREATE TABLE IF NOT EXISTS account_types (
    type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(50) UNIQUE NOT NULL, -- SAVINGS, CURRENT, SALARY
    min_balance DECIMAL(15,2) DEFAULT 0.00,
    daily_transfer_limit DECIMAL(15,2) DEFAULT 50000.00,
    annual_interest_rate DECIMAL(5,2) DEFAULT 3.50,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 10. Bank Accounts Table
CREATE TABLE IF NOT EXISTS bank_accounts (
    account_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    account_number VARCHAR(20) UNIQUE NOT NULL,
    customer_id BIGINT NOT NULL,
    type_id INT NOT NULL,
    branch_id INT NOT NULL,
    available_balance DECIMAL(15,2) DEFAULT 0.00,
    ledger_balance DECIMAL(15,2) DEFAULT 0.00,
    status ENUM('ACTIVE', 'INACTIVE', 'FROZEN', 'CLOSED') DEFAULT 'ACTIVE',
    opened_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (type_id) REFERENCES account_types(type_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id),
    INDEX idx_acc_number (account_number)
) ENGINE=InnoDB;

-- 11. Account Holders Table (for joint accounts)
CREATE TABLE IF NOT EXISTS account_holders (
    holder_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    account_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    is_primary TINYINT(1) DEFAULT 0,
    relationship VARCHAR(50),
    FOREIGN KEY (account_id) REFERENCES bank_accounts(account_id) ON DELETE CASCADE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

-- 12. Account Nominees Table
CREATE TABLE IF NOT EXISTS account_nominees (
    nominee_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    account_id BIGINT NOT NULL,
    nominee_name VARCHAR(100) NOT NULL,
    relationship VARCHAR(50) NOT NULL,
    nominee_dob DATE NOT NULL,
    guardian_name VARCHAR(100),
    contact_phone VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES bank_accounts(account_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 13. Account Applications Table
CREATE TABLE IF NOT EXISTS account_applications (
    application_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    type_id INT NOT NULL,
    branch_id INT NOT NULL,
    status ENUM('PENDING', 'APPROVED', 'REJECTED') DEFAULT 'PENDING',
    remarks VARCHAR(255),
    reviewed_by BIGINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (type_id) REFERENCES account_types(type_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
) ENGINE=InnoDB;

-- 14. Beneficiaries Table
CREATE TABLE IF NOT EXISTS beneficiaries (
    beneficiary_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    nickname VARCHAR(50) NOT NULL,
    account_number VARCHAR(20) NOT NULL,
    confirm_account_number VARCHAR(20) NOT NULL,
    ifsc_code VARCHAR(11) NOT NULL,
    bank_name VARCHAR(100) DEFAULT 'SK Public Service Bank of India',
    is_internal TINYINT(1) DEFAULT 1,
    is_verified TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 15. Transactions Master Table
CREATE TABLE IF NOT EXISTS transactions (
    transaction_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    transaction_ref VARCHAR(36) UNIQUE NOT NULL,
    idempotency_key VARCHAR(64) UNIQUE,
    from_account_id BIGINT,
    to_account_id BIGINT,
    amount DECIMAL(15,2) NOT NULL,
    fee DECIMAL(10,2) DEFAULT 0.00,
    channel ENUM('WEB', 'ANDROID', 'ATM', 'BRANCH', 'API') NOT NULL,
    transaction_type ENUM('TRANSFER', 'DEPOSIT', 'WITHDRAWAL', 'BILL_PAYMENT', 'RECHARGE', 'LOAN_EMI', 'FD_OPEN', 'INTEREST_CREDIT') NOT NULL,
    payment_mode ENUM('INTERNAL', 'UPI', 'IMPS', 'NEFT', 'RTGS', 'CARD') NOT NULL,
    status ENUM('INITIATED', 'PENDING', 'PROCESSING', 'SUCCESS', 'FAILED', 'REVERSED', 'REFUNDED') DEFAULT 'INITIATED',
    failure_reason VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (from_account_id) REFERENCES bank_accounts(account_id),
    FOREIGN KEY (to_account_id) REFERENCES bank_accounts(account_id),
    INDEX idx_trans_ref (transaction_ref),
    INDEX idx_trans_created (created_at)
) ENGINE=InnoDB;

-- 16. Double-Entry Ledger Entries Table
CREATE TABLE IF NOT EXISTS ledger_entries (
    ledger_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    transaction_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    entry_type ENUM('DEBIT', 'CREDIT') NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    balance_after DECIMAL(15,2) NOT NULL,
    description VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id),
    FOREIGN KEY (account_id) REFERENCES bank_accounts(account_id),
    INDEX idx_ledger_acc (account_id)
) ENGINE=InnoDB;

-- 17. Payment Requests Table (QR / Collect Money)
CREATE TABLE IF NOT EXISTS payment_requests (
    request_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    request_ref VARCHAR(36) UNIQUE NOT NULL,
    payer_customer_id BIGINT,
    payee_account_id BIGINT NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    note VARCHAR(255),
    status ENUM('PENDING', 'COMPLETED', 'REJECTED', 'EXPIRED') DEFAULT 'PENDING',
    expires_at TIMESTAMP NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (payee_account_id) REFERENCES bank_accounts(account_id)
) ENGINE=InnoDB;

-- 18. Payment Refunds Table
CREATE TABLE IF NOT EXISTS payment_refunds (
    refund_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    refund_ref VARCHAR(36) UNIQUE NOT NULL,
    original_transaction_id BIGINT NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    reason VARCHAR(255) NOT NULL,
    status ENUM('PENDING', 'APPROVED', 'REJECTED', 'COMPLETED') DEFAULT 'PENDING',
    approved_by BIGINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (original_transaction_id) REFERENCES transactions(transaction_id)
) ENGINE=InnoDB;

-- 19. Payment Reversals Table
CREATE TABLE IF NOT EXISTS payment_reversals (
    reversal_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    reversal_ref VARCHAR(36) UNIQUE NOT NULL,
    original_transaction_id BIGINT NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    reason VARCHAR(255) NOT NULL,
    approved_by BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (original_transaction_id) REFERENCES transactions(transaction_id)
) ENGINE=InnoDB;

-- 20. Payment Reconciliation Table
CREATE TABLE IF NOT EXISTS payment_reconciliation (
    reconciliation_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    transaction_id BIGINT NOT NULL,
    provider_name VARCHAR(50) NOT NULL,
    provider_reference VARCHAR(100) NOT NULL,
    reconciliation_status ENUM('MATCHED', 'MISMATCHED', 'PENDING') DEFAULT 'PENDING',
    reconciled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id)
) ENGINE=InnoDB;

-- 21. Idempotency Records Table
CREATE TABLE IF NOT EXISTS idempotency_records (
    idempotency_key VARCHAR(64) PRIMARY KEY,
    user_id BIGINT NOT NULL,
    response_json LONGTEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
) ENGINE=InnoDB;

-- 22. Cards Table
CREATE TABLE IF NOT EXISTS cards (
    card_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    account_id BIGINT NOT NULL,
    card_number_hash VARCHAR(255) UNIQUE NOT NULL,
    masked_card_number VARCHAR(19) NOT NULL,
    card_holder_name VARCHAR(100) NOT NULL,
    expiry_month INT NOT NULL,
    expiry_year INT NOT NULL,
    card_type ENUM('VIRTUAL', 'PHYSICAL') DEFAULT 'VIRTUAL',
    network ENUM('RUPAY', 'VISA', 'MASTERCARD') DEFAULT 'RUPAY',
    is_active TINYINT(1) DEFAULT 1,
    is_blocked TINYINT(1) DEFAULT 0,
    daily_online_limit DECIMAL(15,2) DEFAULT 25000.00,
    daily_atm_limit DECIMAL(15,2) DEFAULT 10000.00,
    domestic_enabled TINYINT(1) DEFAULT 1,
    international_enabled TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES bank_accounts(account_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 23. Card Requests Table
CREATE TABLE IF NOT EXISTS card_requests (
    request_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    account_id BIGINT NOT NULL,
    card_type ENUM('VIRTUAL', 'PHYSICAL') NOT NULL,
    delivery_address VARCHAR(255),
    status ENUM('PENDING', 'APPROVED', 'DISPATCHED', 'REJECTED') DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES bank_accounts(account_id)
) ENGINE=InnoDB;

-- 24. KYC Records Table
CREATE TABLE IF NOT EXISTS kyc_records (
    kyc_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    id_type ENUM('PAN', 'AADHAAR', 'PASSPORT', 'VOTER_ID', 'DRIVING_LICENSE') NOT NULL,
    id_number VARCHAR(50) NOT NULL,
    verification_status ENUM('PENDING', 'VERIFIED', 'REJECTED') DEFAULT 'PENDING',
    verified_by BIGINT,
    rejection_reason VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 25. KYC Documents Table
CREATE TABLE IF NOT EXISTS kyc_documents (
    document_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    kyc_id BIGINT NOT NULL,
    document_type VARCHAR(50) NOT NULL,
    file_path VARCHAR(255) NOT NULL,
    file_name VARCHAR(100) NOT NULL,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (kyc_id) REFERENCES kyc_records(kyc_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 26. OTP Verifications Table
CREATE TABLE IF NOT EXISTS otp_verifications (
    otp_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    mobile_or_email VARCHAR(100) NOT NULL,
    otp_code VARCHAR(10) NOT NULL,
    purpose ENUM('LOGIN', 'REGISTER', 'TRANSFER', 'RESET_PASSWORD') NOT NULL,
    is_verified TINYINT(1) DEFAULT 0,
    expires_at TIMESTAMP NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_otp_target (mobile_or_email)
) ENGINE=InnoDB;

-- 27. Login Sessions Table
CREATE TABLE IF NOT EXISTS login_sessions (
    session_id VARCHAR(64) PRIMARY KEY,
    user_id BIGINT NOT NULL,
    ip_address VARCHAR(45) NOT NULL,
    user_agent VARCHAR(255),
    device_name VARCHAR(100),
    expires_at TIMESTAMP NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 28. Registered Devices Table
CREATE TABLE IF NOT EXISTS registered_devices (
    device_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    device_fingerprint VARCHAR(128) NOT NULL,
    device_model VARCHAR(100),
    os_version VARCHAR(50),
    push_token VARCHAR(255),
    is_trusted TINYINT(1) DEFAULT 1,
    last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 29. Fixed Deposits Table
CREATE TABLE IF NOT EXISTS fixed_deposits (
    fd_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    fd_number VARCHAR(20) UNIQUE NOT NULL,
    account_id BIGINT NOT NULL,
    principal_amount DECIMAL(15,2) NOT NULL,
    interest_rate DECIMAL(5,2) NOT NULL,
    tenure_months INT NOT NULL,
    maturity_amount DECIMAL(15,2) NOT NULL,
    maturity_date DATE NOT NULL,
    status ENUM('ACTIVE', 'MATURED', 'CLOSED_PREMATURE') DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES bank_accounts(account_id)
) ENGINE=InnoDB;

-- 30. Recurring Deposits Table
CREATE TABLE IF NOT EXISTS recurring_deposits (
    rd_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    rd_number VARCHAR(20) UNIQUE NOT NULL,
    account_id BIGINT NOT NULL,
    monthly_installment DECIMAL(15,2) NOT NULL,
    interest_rate DECIMAL(5,2) NOT NULL,
    tenure_months INT NOT NULL,
    maturity_amount DECIMAL(15,2) NOT NULL,
    maturity_date DATE NOT NULL,
    status ENUM('ACTIVE', 'MATURED', 'CLOSED_PREMATURE') DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES bank_accounts(account_id)
) ENGINE=InnoDB;

-- 31. Loans Table
CREATE TABLE IF NOT EXISTS loans (
    loan_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    loan_number VARCHAR(20) UNIQUE NOT NULL,
    account_id BIGINT NOT NULL,
    loan_type ENUM('PERSONAL', 'HOME', 'EDUCATION', 'VEHICLE', 'GOLD') NOT NULL,
    principal_amount DECIMAL(15,2) NOT NULL,
    interest_rate DECIMAL(5,2) NOT NULL,
    tenure_months INT NOT NULL,
    monthly_emi DECIMAL(15,2) NOT NULL,
    outstanding_balance DECIMAL(15,2) NOT NULL,
    status ENUM('ACTIVE', 'CLOSED', 'DEFAULTED') DEFAULT 'ACTIVE',
    disbursed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES bank_accounts(account_id)
) ENGINE=InnoDB;

-- 32. Loan Applications Table
CREATE TABLE IF NOT EXISTS loan_applications (
    application_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    loan_type ENUM('PERSONAL', 'HOME', 'EDUCATION', 'VEHICLE', 'GOLD') NOT NULL,
    requested_amount DECIMAL(15,2) NOT NULL,
    tenure_months INT NOT NULL,
    annual_income DECIMAL(15,2) NOT NULL,
    status ENUM('PENDING', 'APPROVED', 'REJECTED') DEFAULT 'PENDING',
    remarks VARCHAR(255),
    reviewed_by BIGINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

-- 33. Loan Repayments Table
CREATE TABLE IF NOT EXISTS loan_repayments (
    repayment_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    loan_id BIGINT NOT NULL,
    transaction_id BIGINT NOT NULL,
    emi_amount DECIMAL(15,2) NOT NULL,
    principal_component DECIMAL(15,2) NOT NULL,
    interest_component DECIMAL(15,2) NOT NULL,
    paid_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id),
    FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id)
) ENGINE=InnoDB;

-- 34. Cheque Requests Table
CREATE TABLE IF NOT EXISTS cheque_requests (
    request_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    account_id BIGINT NOT NULL,
    leaves_count INT DEFAULT 25,
    status ENUM('PENDING', 'APPROVED', 'DISPATCHED', 'REJECTED') DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES bank_accounts(account_id)
) ENGINE=InnoDB;

-- 35. Service Requests Table
CREATE TABLE IF NOT EXISTS service_requests (
    request_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    request_type VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    status ENUM('OPEN', 'IN_PROGRESS', 'RESOLVED', 'CLOSED') DEFAULT 'OPEN',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

-- 36. Complaints Table
CREATE TABLE IF NOT EXISTS complaints (
    complaint_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    subject VARCHAR(100) NOT NULL,
    category ENUM('TRANSACTION', 'CARD', 'ACCOUNT', 'LOAN', 'OTHER') NOT NULL,
    description TEXT NOT NULL,
    status ENUM('OPEN', 'UNDER_INVESTIGATION', 'RESOLVED', 'REJECTED') DEFAULT 'OPEN',
    assigned_to BIGINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

-- 37. Notifications Table
CREATE TABLE IF NOT EXISTS notifications (
    notification_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    title VARCHAR(100) NOT NULL,
    message VARCHAR(255) NOT NULL,
    type ENUM('INFO', 'ALERT', 'SECURITY', 'TRANSACTION') DEFAULT 'INFO',
    is_read TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 38. Notification Preferences Table
CREATE TABLE IF NOT EXISTS notification_preferences (
    user_id BIGINT PRIMARY KEY,
    email_alerts TINYINT(1) DEFAULT 1,
    sms_alerts TINYINT(1) DEFAULT 1,
    push_alerts TINYINT(1) DEFAULT 1,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 39. Admin Approvals (Maker-Checker Queue) Table
CREATE TABLE IF NOT EXISTS admin_approvals (
    approval_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    operation_type VARCHAR(50) NOT NULL, -- REVERSAL, REFUND, HIGH_VALUE_TRANSFER, LOAN_APPROVAL
    reference_id BIGINT NOT NULL,
    maker_admin_id BIGINT NOT NULL,
    checker_admin_id BIGINT,
    status ENUM('PENDING', 'APPROVED', 'REJECTED') DEFAULT 'PENDING',
    payload_json LONGTEXT,
    remarks VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (maker_admin_id) REFERENCES users(user_id)
) ENGINE=InnoDB;

-- 40. Audit Logs Table
CREATE TABLE IF NOT EXISTS audit_logs (
    log_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    action VARCHAR(100) NOT NULL,
    entity_name VARCHAR(50) NOT NULL,
    entity_id VARCHAR(50),
    ip_address VARCHAR(45),
    details TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_audit_created (created_at)
) ENGINE=InnoDB;

-- 41. Fraud Alerts Table
CREATE TABLE IF NOT EXISTS fraud_alerts (
    alert_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    transaction_id BIGINT,
    risk_score DECIMAL(5,2) NOT NULL,
    reason VARCHAR(255) NOT NULL,
    status ENUM('NEW', 'INVESTIGATING', 'DISMISSED', 'CONFIRMED_FRAUD') DEFAULT 'NEW',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
) ENGINE=InnoDB;

-- 42. Transaction Limits Table
CREATE TABLE IF NOT EXISTS transaction_limits (
    limit_id INT AUTO_INCREMENT PRIMARY KEY,
    account_type_id INT NOT NULL,
    channel VARCHAR(20) NOT NULL,
    max_per_tx DECIMAL(15,2) NOT NULL,
    max_daily DECIMAL(15,2) NOT NULL,
    FOREIGN KEY (account_type_id) REFERENCES account_types(type_id)
) ENGINE=InnoDB;

-- 43. Banking Products Table
CREATE TABLE IF NOT EXISTS banking_products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category ENUM('SAVINGS', 'CURRENT', 'FD', 'RD', 'LOAN', 'CARD') NOT NULL,
    description TEXT,
    is_active TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 44. Interest Rates Table
CREATE TABLE IF NOT EXISTS interest_rates (
    rate_id INT AUTO_INCREMENT PRIMARY KEY,
    product_type VARCHAR(50) NOT NULL,
    tenure_min_months INT DEFAULT 0,
    tenure_max_months INT DEFAULT 120,
    rate DECIMAL(5,2) NOT NULL,
    effective_date DATE NOT NULL
) ENGINE=InnoDB;

-- 45. System Settings Table
CREATE TABLE IF NOT EXISTS system_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value VARCHAR(255) NOT NULL,
    description VARCHAR(255)
) ENGINE=InnoDB;

-- 46. Provider Configurations Table
CREATE TABLE IF NOT EXISTS provider_configurations (
    provider_id INT AUTO_INCREMENT PRIMARY KEY,
    provider_name VARCHAR(50) UNIQUE NOT NULL, -- UPI, IMPS, NEFT, SMS, EMAIL
    is_sandbox TINYINT(1) DEFAULT 1,
    endpoint_url VARCHAR(255),
    api_key_masked VARCHAR(100),
    is_enabled TINYINT(1) DEFAULT 1
) ENGINE=InnoDB;

-- 47. Application Versions Table
CREATE TABLE IF NOT EXISTS application_versions (
    version_id INT AUTO_INCREMENT PRIMARY KEY,
    platform ENUM('ANDROID', 'WEB') NOT NULL,
    version_name VARCHAR(20) NOT NULL,
    version_code INT NOT NULL,
    force_update TINYINT(1) DEFAULT 0,
    release_notes TEXT,
    released_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 48. App Releases Table (APK Releases & Distribution)
CREATE TABLE IF NOT EXISTS app_releases (
    release_id INT AUTO_INCREMENT PRIMARY KEY,
    version_name VARCHAR(20) NOT NULL,
    version_code INT UNIQUE NOT NULL,
    min_sdk_version INT DEFAULT 24,
    apk_file_path VARCHAR(255) NOT NULL,
    apk_size_bytes BIGINT NOT NULL,
    sha256_checksum VARCHAR(64) NOT NULL,
    release_notes TEXT,
    is_published TINYINT(1) DEFAULT 1,
    force_update TINYINT(1) DEFAULT 0,
    published_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 49. App Download Logs Table
CREATE TABLE IF NOT EXISTS app_download_logs (
    log_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    release_id INT NOT NULL,
    ip_address VARCHAR(45) NOT NULL,
    user_agent VARCHAR(255),
    downloaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (release_id) REFERENCES app_releases(release_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 50. App Update Events Table
CREATE TABLE IF NOT EXISTS app_update_events (
    event_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    device_id VARCHAR(100),
    installed_version_code INT NOT NULL,
    target_version_code INT NOT NULL,
    status ENUM('CHECKED', 'DISMISSED', 'DOWNLOADING', 'INSTALLED', 'FAILED') DEFAULT 'CHECKED',
    event_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 51. Customer Payment Profiles Table
CREATE TABLE IF NOT EXISTS customer_payment_profiles (
    profile_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id BIGINT UNIQUE NOT NULL,
    default_account_id BIGINT NOT NULL,
    primary_vpa VARCHAR(100) UNIQUE,
    preferred_payment_method VARCHAR(20) DEFAULT 'INTERNAL',
    is_active TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (default_account_id) REFERENCES bank_accounts(account_id)
) ENGINE=InnoDB;

-- 52. Customer Mobile Mappings Table
CREATE TABLE IF NOT EXISTS customer_mobile_mappings (
    mapping_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    normalized_mobile VARCHAR(15) UNIQUE NOT NULL,
    customer_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    is_verified TINYINT(1) DEFAULT 1,
    linked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (account_id) REFERENCES bank_accounts(account_id)
) ENGINE=InnoDB;

-- 53. UPI Profiles Table
CREATE TABLE IF NOT EXISTS upi_profiles (
    upi_profile_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id BIGINT UNIQUE NOT NULL,
    upi_pin_hash VARCHAR(255),
    daily_upi_limit DECIMAL(15,2) DEFAULT 100000.00,
    is_active TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 54. UPI ID Mappings Table
CREATE TABLE IF NOT EXISTS upi_id_mappings (
    vpa_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    upi_id VARCHAR(100) UNIQUE NOT NULL, -- e.g. username@skpsbi
    customer_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    is_primary TINYINT(1) DEFAULT 1,
    status ENUM('ACTIVE', 'DEACTIVATED') DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (account_id) REFERENCES bank_accounts(account_id)
) ENGINE=InnoDB;

-- 55. Beneficiary Accounts Table
CREATE TABLE IF NOT EXISTS beneficiary_accounts (
    beneficiary_account_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    nickname VARCHAR(50) NOT NULL,
    identifier_type ENUM('MOBILE', 'UPI_ID', 'ACCOUNT_IFSC') NOT NULL,
    account_number_or_vpa VARCHAR(100) NOT NULL,
    ifsc_code VARCHAR(11),
    bank_name VARCHAR(100) DEFAULT 'SK Public Service Bank of India',
    verified_name VARCHAR(100) NOT NULL,
    is_internal TINYINT(1) DEFAULT 1,
    is_verified TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 56. Receiver Verification Logs Table (CRITICAL REQUISITE FOR VERIFICATION AUDIT)
CREATE TABLE IF NOT EXISTS receiver_verification_logs (
    log_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    sender_customer_id BIGINT NOT NULL,
    receiver_identifier_type ENUM('MOBILE', 'UPI_ID', 'ACCOUNT_IFSC', 'QR_CODE') NOT NULL,
    receiver_identifier_raw VARCHAR(255) NOT NULL,
    verified_display_name VARCHAR(150) NOT NULL,
    verification_status ENUM('VERIFIED', 'FAILED', 'UNAVAILABLE') NOT NULL,
    provider_name VARCHAR(50) DEFAULT 'INTERNAL_SK_REGISTRY',
    provider_reference VARCHAR(100),
    masked_account_number VARCHAR(30),
    verified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

-- 57. QR Payment Requests Table
CREATE TABLE IF NOT EXISTS qr_payment_requests (
    qr_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    qr_token VARCHAR(128) UNIQUE NOT NULL,
    account_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    requested_amount DECIMAL(15,2),
    note VARCHAR(255),
    signature VARCHAR(255) NOT NULL,
    expires_at TIMESTAMP NOT NULL,
    status ENUM('ACTIVE', 'EXPIRED', 'COMPLETED') DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES bank_accounts(account_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

-- 58. QR Payment Sessions Table
CREATE TABLE IF NOT EXISTS qr_payment_sessions (
    session_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    qr_id BIGINT NOT NULL,
    sender_customer_id BIGINT NOT NULL,
    scanned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('SCANNED', 'VERIFIED', 'CONFIRMED', 'CANCELLED') DEFAULT 'SCANNED',
    FOREIGN KEY (qr_id) REFERENCES qr_payment_requests(qr_id),
    FOREIGN KEY (sender_customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

-- 59. Payment Provider Logs Table
CREATE TABLE IF NOT EXISTS payment_provider_logs (
    log_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    transaction_id BIGINT,
    provider_name VARCHAR(50) NOT NULL,
    request_payload LONGTEXT,
    response_payload LONGTEXT,
    http_status INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 60. Payment Disputes Table
CREATE TABLE IF NOT EXISTS payment_disputes (
    dispute_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    transaction_id BIGINT NOT NULL,
    dispute_reason VARCHAR(255) NOT NULL,
    status ENUM('OPEN', 'UNDER_REVIEW', 'RESOLVED', 'REJECTED') DEFAULT 'OPEN',
    resolution_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id)
) ENGINE=InnoDB;

-- Enable Foreign Key checks
SET FOREIGN_KEY_CHECKS = 1;
