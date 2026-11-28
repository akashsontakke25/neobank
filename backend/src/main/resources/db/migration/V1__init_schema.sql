CREATE TABLE users (
                       id BIGINT AUTO_INCREMENT PRIMARY KEY,
                       full_name VARCHAR(120) NOT NULL,
                       email VARCHAR(150) NOT NULL UNIQUE,
                       phone VARCHAR(20) NOT NULL UNIQUE,
                       password_hash VARCHAR(255) NOT NULL,
                       role ENUM('CUSTOMER','TELLER','MANAGER','ADMIN') NOT NULL,
                       status ENUM('ACTIVE','LOCKED','DISABLED') NOT NULL DEFAULT 'ACTIVE',
                       created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE kyc_documents (
                               id BIGINT AUTO_INCREMENT PRIMARY KEY,
                               user_id BIGINT NOT NULL,
                               doc_type VARCHAR(40) NOT NULL,
                               doc_reference VARCHAR(100) NOT NULL,
                               status ENUM('PENDING','APPROVED','REJECTED') NOT NULL DEFAULT 'PENDING',
                               reviewed_by BIGINT NULL,
                               reviewed_at TIMESTAMP NULL,
                               FOREIGN KEY (user_id) REFERENCES users(id),
                               FOREIGN KEY (reviewed_by) REFERENCES users(id)
);

CREATE TABLE accounts (
                          id BIGINT AUTO_INCREMENT PRIMARY KEY,
                          account_number VARCHAR(20) NOT NULL UNIQUE,
                          user_id BIGINT NOT NULL,
                          type ENUM('SAVINGS','CURRENT') NOT NULL,
                          balance DECIMAL(19,2) NOT NULL DEFAULT 0.00,
                          status ENUM('PENDING','ACTIVE','FROZEN','CLOSED') NOT NULL DEFAULT 'PENDING',
                          version BIGINT NOT NULL DEFAULT 0,
                          created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                          CONSTRAINT chk_balance CHECK (balance >= 0),
                          FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE transactions (
                              id BIGINT AUTO_INCREMENT PRIMARY KEY,
                              idempotency_key VARCHAR(64) NOT NULL UNIQUE,
                              from_account_id BIGINT NULL,
                              to_account_id BIGINT NULL,
                              amount DECIMAL(19,2) NOT NULL,
                              type ENUM('DEPOSIT','WITHDRAWAL','TRANSFER') NOT NULL,
                              status ENUM('PENDING','SUCCESS','FAILED') NOT NULL,
                              remarks VARCHAR(255),
                              initiated_by BIGINT NOT NULL,
                              created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                              CONSTRAINT chk_amount CHECK (amount > 0),
                              FOREIGN KEY (from_account_id) REFERENCES accounts(id),
                              FOREIGN KEY (to_account_id) REFERENCES accounts(id),
                              FOREIGN KEY (initiated_by) REFERENCES users(id),
                              INDEX idx_tx_from (from_account_id, created_at),
                              INDEX idx_tx_to (to_account_id, created_at)
);

CREATE TABLE beneficiaries (
                               id BIGINT AUTO_INCREMENT PRIMARY KEY,
                               user_id BIGINT NOT NULL,
                               nickname VARCHAR(80) NOT NULL,
                               account_number VARCHAR(20) NOT NULL,
                               UNIQUE (user_id, account_number),
                               FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE audit_logs (
                            id BIGINT AUTO_INCREMENT PRIMARY KEY,
                            actor_id BIGINT NOT NULL,
                            action VARCHAR(80) NOT NULL,
                            entity_type VARCHAR(50) NOT NULL,
                            entity_id BIGINT NULL,
                            details JSON NULL,
                            created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                            FOREIGN KEY (actor_id) REFERENCES users(id)
);