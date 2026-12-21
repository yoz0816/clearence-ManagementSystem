-- Debre Berhan University (DBU) Student Clearance Management System
-- MySQL 8 Reference Schema (Hibernate ddl-auto=update manages tables automatically)

CREATE DATABASE IF NOT EXISTS dbu_clearance_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE dbu_clearance_db;

CREATE TABLE IF NOT EXISTS user_accounts (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  identifier VARCHAR(64) NOT NULL UNIQUE,
  email VARCHAR(150) NOT NULL UNIQUE,
  full_name VARCHAR(150) NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  role VARCHAR(40) NOT NULL,
  department_id BIGINT NULL,
  department_name VARCHAR(150) NULL,
  status VARCHAR(30) NOT NULL DEFAULT 'Active'
);

CREATE TABLE IF NOT EXISTS departments (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(16) NOT NULL UNIQUE,
  name VARCHAR(150) NOT NULL,
  head_name VARCHAR(150) NOT NULL,
  email VARCHAR(150) NOT NULL,
  location VARCHAR(200) NOT NULL,
  required BOOLEAN NOT NULL DEFAULT TRUE,
  active BOOLEAN NOT NULL DEFAULT TRUE,
  description VARCHAR(500)
);

CREATE TABLE IF NOT EXISTS students (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  student_id VARCHAR(50) NOT NULL UNIQUE,
  first_name VARCHAR(80),
  last_name VARCHAR(80),
  full_name VARCHAR(160) NOT NULL,
  sex VARCHAR(16),
  email VARCHAR(150) NOT NULL UNIQUE,
  phone VARCHAR(50),
  faculty VARCHAR(150),
  department VARCHAR(150),
  program VARCHAR(150),
  class_year VARCHAR(60),
  academic_year VARCHAR(60),
  study_academic_year VARCHAR(30),
  graduation_class VARCHAR(16),
  address VARCHAR(255),
  emergency_contact VARCHAR(160),
  account_status VARCHAR(30) NOT NULL DEFAULT 'Active',
  created_at VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS department_officers (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  staff_id VARCHAR(50) NOT NULL UNIQUE,
  full_name VARCHAR(150) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  department_id BIGINT NOT NULL,
  department_name VARCHAR(150) NOT NULL,
  role VARCHAR(40) NOT NULL DEFAULT 'DEPARTMENT_OFFICER',
  status VARCHAR(30) NOT NULL DEFAULT 'Active',
  phone VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS clearance_requests (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  reference_no VARCHAR(60) NOT NULL UNIQUE,
  student_id VARCHAR(50) NOT NULL,
  student_name VARCHAR(160) NOT NULL,
  program VARCHAR(150),
  faculty VARCHAR(150),
  reason VARCHAR(120) NOT NULL,
  academic_session VARCHAR(40),
  submitted_at VARCHAR(40),
  notes VARCHAR(1000),
  overall_status VARCHAR(40) NOT NULL DEFAULT 'Pending',
  certificate_no VARCHAR(80),
  registrar_archived BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE IF NOT EXISTS department_reviews (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  clearance_request_id BIGINT NOT NULL,
  department_id BIGINT NOT NULL,
  department_name VARCHAR(150) NOT NULL,
  status VARCHAR(30) NOT NULL DEFAULT 'Pending',
  officer_name VARCHAR(150),
  reviewed_at VARCHAR(40),
  comment VARCHAR(1000),
  CONSTRAINT fk_review_request FOREIGN KEY (clearance_request_id) REFERENCES clearance_requests(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS lent_materials (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  department_id BIGINT NOT NULL,
  department_name VARCHAR(150) NOT NULL,
  student_id VARCHAR(50) NOT NULL,
  student_name VARCHAR(160) NOT NULL,
  item_code VARCHAR(60) NOT NULL,
  item_name VARCHAR(200) NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  lent_date VARCHAR(30),
  status VARCHAR(30) NOT NULL DEFAULT 'Unreturned',
  synced_to_central BOOLEAN NOT NULL DEFAULT FALSE,
  notes VARCHAR(500)
);

CREATE TABLE IF NOT EXISTS notifications (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  student_id VARCHAR(50) NOT NULL,
  title VARCHAR(200) NOT NULL,
  message VARCHAR(1000) NOT NULL,
  type VARCHAR(30) NOT NULL,
  created_at VARCHAR(40),
  is_read BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE IF NOT EXISTS activity_logs (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  actor VARCHAR(160) NOT NULL,
  action VARCHAR(500) NOT NULL,
  status VARCHAR(30) NOT NULL,
  time VARCHAR(40)
);
