-- =====================================================
-- DATABASE
-- =====================================================

CREATE DATABASE IF NOT EXISTS loan_management_system;

USE loan_management_system;

-- =====================================================
-- USERS TABLE
-- =====================================================

CREATE TABLE users (

                       id BIGINT PRIMARY KEY AUTO_INCREMENT,

                       first_name VARCHAR(50) NOT NULL,

                       last_name VARCHAR(50) NOT NULL,

                       email VARCHAR(100) NOT NULL UNIQUE,

                       mobile_number VARCHAR(15) NOT NULL UNIQUE,

                       password VARCHAR(255) NOT NULL,

                       account_status ENUM('ACTIVE','INACTIVE','BLOCKED')
        DEFAULT 'ACTIVE',

                       email_verified BOOLEAN DEFAULT FALSE,

                       mobile_verified BOOLEAN DEFAULT FALSE,

                       last_login TIMESTAMP NULL,

                       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

                       updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                           ON UPDATE CURRENT_TIMESTAMP

);