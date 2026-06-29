-- =====================================================================
-- PATCH SCRIPT — run this ONLY if you already ran database_setup.sql
-- before and don't want to lose your existing restaurant/menu data.
--
-- This just adds the new "phone" column to the existing "user" table.
-- Run this in MySQL Workbench the same way you ran the first script:
-- File -> Open SQL Script -> select this file -> click the lightning
-- bolt to execute.
-- =====================================================================

USE fooddelivery;

ALTER TABLE user ADD COLUMN phone VARCHAR(15) UNIQUE AFTER email;

-- Give the existing sample test user a phone number too,
-- so you can test "Forgot Password" with it (OTP demo).
UPDATE user SET phone = '9876543210' WHERE email = 'test@example.com';

-- Verify the column was added
SELECT id, name, email, phone, role FROM user;
