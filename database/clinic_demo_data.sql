-- Clinic demo data for supplied V5 schema. Local testing only.
-- Import ONCE into existing clinic_pharmacy_db. No DDL, UPDATE or DELETE.
-- Existing admin and audit/login records are untouched.
-- Safety guard: no non-admin users and no existing clinical records.
USE `clinic_pharmacy_db`;
START TRANSACTION;
SET @admin := (SELECT user_id FROM users WHERE username='admin' AND role='admin' LIMIT 1);
SET @seed := IF(@admin IS NOT NULL AND (SELECT COUNT(*) FROM users)=1
 AND (SELECT COUNT(*) FROM patients)=0 AND (SELECT COUNT(*) FROM doctors)=0
 AND (SELECT COUNT(*) FROM doctor_schedules)=0
 AND (SELECT COUNT(*) FROM doctor_schedule_breaks)=0
 AND (SELECT COUNT(*) FROM doctor_schedule_exceptions)=0
 AND (SELECT COUNT(*) FROM doctor_daily_limits)=0
 AND (SELECT COUNT(*) FROM patient_change_history)=0,1,0);

INSERT INTO `users` (`username`, `email`, `password_hash`, `role`, `status`, `created_by`)
SELECT 'demo_admin', 'demo_admin@example.test', '$2y$12$QWljuyfxMqab/pMdbsRLOuknb3ifCMrX4FGtVkSAn7gQphO9.w3/q', 'admin', 'active', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `users` (`username`, `email`, `password_hash`, `role`, `status`, `created_by`)
SELECT 'demo_reception', 'demo_reception@example.test', '$2y$12$lkJKJQ4I0Ivv8ndXcRHctOkF2NP5QzGp3N0GKtmk5HWriyF2nekgq', 'receptionist', 'active', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `users` (`username`, `email`, `password_hash`, `role`, `status`, `created_by`)
SELECT 'demo_pharmacy', 'demo_pharmacy@example.test', '$2y$12$3zINt8JazEbY5i.XPF9raOv7IwZx0brig54iZ7/kLJIn4rlnxxUty', 'pharmacist', 'active', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `users` (`username`, `email`, `password_hash`, `role`, `status`, `created_by`)
SELECT 'demo_inactive', 'demo_inactive@example.test', '$2y$12$jsgoqeQcC4Eceg82QP4C3uII7/vlDeVo4lOL4unJG6SenG9Iligt2', 'receptionist', 'inactive', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `users` (`username`, `email`, `password_hash`, `role`, `status`, `created_by`)
SELECT 'demo_dr_arif', 'demo_dr_arif@example.test', '$2y$12$fDHEeLr9XPvT6wR00aWM9e1Gg8HN3J1R4v8h99/tvrzT2aF8sZhui', 'doctor', 'active', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `users` (`username`, `email`, `password_hash`, `role`, `status`, `created_by`)
SELECT 'demo_dr_nusrat', 'demo_dr_nusrat@example.test', '$2y$12$rJTTY1B1bcoC/QTo8BcVLeYNAWmf7QrmVMJUslWiUcMiHxPN6CFzy', 'doctor', 'active', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `users` (`username`, `email`, `password_hash`, `role`, `status`, `created_by`)
SELECT 'demo_dr_farhan', 'demo_dr_farhan@example.test', '$2y$12$0zwPl0n5NGv.tra4A31cc.ZeNwB7dDIqtVMB0hsVmE9t06q8NBc62', 'doctor', 'active', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `users` (`username`, `email`, `password_hash`, `role`, `status`, `created_by`)
SELECT 'demo_dr_sadia', 'demo_dr_sadia@example.test', '$2y$12$E3lWOLPxNrYmK9OmktIKtOi097HAWRhhihSPNqtJHr4gHQ44o6z4q', 'doctor', 'active', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `users` (`username`, `email`, `password_hash`, `role`, `status`, `created_by`)
SELECT 'demo_dr_tanvir', 'demo_dr_tanvir@example.test', '$2y$12$7FlUBDx4xX1DP08DuOT8IOHqRchep1ehbnIpvVN.FMc76YfQnEVN2', 'doctor', 'active', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `users` (`username`, `email`, `password_hash`, `role`, `status`, `created_by`)
SELECT 'demo_dr_maliha', 'demo_dr_maliha@example.test', '$2y$12$rxylJ/XLflC8BM1B6kiRaukR6JjOhRfN4L1nNa2zlLzZ/BqvvcyFC', 'doctor', 'active', @admin FROM DUAL WHERE @seed = 1;

SET @rec := (SELECT user_id FROM users WHERE username='demo_reception');

INSERT INTO `doctors` (`user_id`, `full_name`, `specialization`, `qualification`, `experience_years`, `consultation_fee`, `default_consultation_minutes`, `daily_appointment_limit`, `professional_bio`)
SELECT (SELECT user_id FROM users WHERE username='demo_dr_arif'), 'Dr. Arif Hasan (Demo)', 'General Medicine', 'MBBS, FCPS (Medicine)', 12, 800, 15, 16, 'Fictional demonstration profile. Not a real medical professional.' FROM DUAL WHERE @seed = 1;

SET @d0 := (SELECT d.doctor_id FROM doctors d JOIN users u ON u.user_id=d.user_id WHERE u.username='demo_dr_arif');

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d0, 1, '09:00:00', '13:00:00', 12, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '11:00:00', '11:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d0, 3, '09:00:00', '13:00:00', 12, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '11:00:00', '11:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d0, 5, '09:00:00', '13:00:00', 12, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '11:00:00', '11:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d0, 7, '09:00:00', '13:00:00', 12, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '11:00:00', '11:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_exceptions` (`doctor_id`, `exception_type`, `start_date`, `end_date`, `start_time`, `end_time`, `reason`, `created_by`)
SELECT @d0, 'leave', DATE_ADD(CURDATE(), INTERVAL 2 DAY), DATE_ADD(CURDATE(), INTERVAL 2 DAY), NULL, NULL, 'Demo leave', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_daily_limits` (`doctor_id`, `limit_date`, `max_appointments`, `created_by`)
SELECT @d0, DATE_ADD(CURDATE(), INTERVAL 4 DAY), 6, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctors` (`user_id`, `full_name`, `specialization`, `qualification`, `experience_years`, `consultation_fee`, `default_consultation_minutes`, `daily_appointment_limit`, `professional_bio`)
SELECT (SELECT user_id FROM users WHERE username='demo_dr_nusrat'), 'Dr. Nusrat Jahan (Demo)', 'Cardiology', 'MBBS, MD (Cardiology)', 10, 1200, 20, 12, 'Fictional demonstration profile. Not a real medical professional.' FROM DUAL WHERE @seed = 1;

SET @d1 := (SELECT d.doctor_id FROM doctors d JOIN users u ON u.user_id=d.user_id WHERE u.username='demo_dr_nusrat');

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d1, 1, '15:00:00', '19:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '17:00:00', '17:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d1, 2, '15:00:00', '19:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '17:00:00', '17:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d1, 4, '15:00:00', '19:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '17:00:00', '17:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d1, 6, '15:00:00', '19:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '17:00:00', '17:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_exceptions` (`doctor_id`, `exception_type`, `start_date`, `end_date`, `start_time`, `end_time`, `reason`, `created_by`)
SELECT @d1, 'leave', DATE_ADD(CURDATE(), INTERVAL 2 DAY), DATE_ADD(CURDATE(), INTERVAL 2 DAY), NULL, NULL, 'Demo leave', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_daily_limits` (`doctor_id`, `limit_date`, `max_appointments`, `created_by`)
SELECT @d1, DATE_ADD(CURDATE(), INTERVAL 4 DAY), 6, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctors` (`user_id`, `full_name`, `specialization`, `qualification`, `experience_years`, `consultation_fee`, `default_consultation_minutes`, `daily_appointment_limit`, `professional_bio`)
SELECT (SELECT user_id FROM users WHERE username='demo_dr_farhan'), 'Dr. Farhan Ahmed (Demo)', 'Dermatology', 'MBBS, DDV', 8, 900, 15, 16, 'Fictional demonstration profile. Not a real medical professional.' FROM DUAL WHERE @seed = 1;

SET @d2 := (SELECT d.doctor_id FROM doctors d JOIN users u ON u.user_id=d.user_id WHERE u.username='demo_dr_farhan');

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d2, 1, '09:00:00', '13:00:00', 12, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '11:00:00', '11:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d2, 3, '09:00:00', '13:00:00', 12, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '11:00:00', '11:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d2, 5, '09:00:00', '13:00:00', 12, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '11:00:00', '11:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d2, 7, '09:00:00', '13:00:00', 12, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '11:00:00', '11:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_exceptions` (`doctor_id`, `exception_type`, `start_date`, `end_date`, `start_time`, `end_time`, `reason`, `created_by`)
SELECT @d2, 'leave', DATE_ADD(CURDATE(), INTERVAL 2 DAY), DATE_ADD(CURDATE(), INTERVAL 2 DAY), NULL, NULL, 'Demo leave', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_daily_limits` (`doctor_id`, `limit_date`, `max_appointments`, `created_by`)
SELECT @d2, DATE_ADD(CURDATE(), INTERVAL 4 DAY), 6, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctors` (`user_id`, `full_name`, `specialization`, `qualification`, `experience_years`, `consultation_fee`, `default_consultation_minutes`, `daily_appointment_limit`, `professional_bio`)
SELECT (SELECT user_id FROM users WHERE username='demo_dr_sadia'), 'Dr. Sadia Rahman (Demo)', 'Pediatrics', 'MBBS, FCPS (Pediatrics)', 9, 1000, 20, 12, 'Fictional demonstration profile. Not a real medical professional.' FROM DUAL WHERE @seed = 1;

SET @d3 := (SELECT d.doctor_id FROM doctors d JOIN users u ON u.user_id=d.user_id WHERE u.username='demo_dr_sadia');

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d3, 1, '15:00:00', '19:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '17:00:00', '17:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d3, 2, '15:00:00', '19:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '17:00:00', '17:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d3, 4, '15:00:00', '19:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '17:00:00', '17:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d3, 6, '15:00:00', '19:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '17:00:00', '17:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_exceptions` (`doctor_id`, `exception_type`, `start_date`, `end_date`, `start_time`, `end_time`, `reason`, `created_by`)
SELECT @d3, 'special_hours', DATE_ADD(CURDATE(), INTERVAL 3 DAY), DATE_ADD(CURDATE(), INTERVAL 3 DAY), '10:00:00', '12:00:00', 'Demo special hours', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_daily_limits` (`doctor_id`, `limit_date`, `max_appointments`, `created_by`)
SELECT @d3, DATE_ADD(CURDATE(), INTERVAL 4 DAY), 6, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctors` (`user_id`, `full_name`, `specialization`, `qualification`, `experience_years`, `consultation_fee`, `default_consultation_minutes`, `daily_appointment_limit`, `professional_bio`)
SELECT (SELECT user_id FROM users WHERE username='demo_dr_tanvir'), 'Dr. Tanvir Islam (Demo)', 'Orthopedics', 'MBBS, MS (Orthopedics)', 14, 1200, 20, 12, 'Fictional demonstration profile. Not a real medical professional.' FROM DUAL WHERE @seed = 1;

SET @d4 := (SELECT d.doctor_id FROM doctors d JOIN users u ON u.user_id=d.user_id WHERE u.username='demo_dr_tanvir');

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d4, 1, '09:00:00', '13:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '11:00:00', '11:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d4, 3, '09:00:00', '13:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '11:00:00', '11:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d4, 5, '09:00:00', '13:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '11:00:00', '11:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d4, 7, '09:00:00', '13:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '11:00:00', '11:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_exceptions` (`doctor_id`, `exception_type`, `start_date`, `end_date`, `start_time`, `end_time`, `reason`, `created_by`)
SELECT @d4, 'special_hours', DATE_ADD(CURDATE(), INTERVAL 3 DAY), DATE_ADD(CURDATE(), INTERVAL 3 DAY), '10:00:00', '12:00:00', 'Demo special hours', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_daily_limits` (`doctor_id`, `limit_date`, `max_appointments`, `created_by`)
SELECT @d4, DATE_ADD(CURDATE(), INTERVAL 4 DAY), 6, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctors` (`user_id`, `full_name`, `specialization`, `qualification`, `experience_years`, `consultation_fee`, `default_consultation_minutes`, `daily_appointment_limit`, `professional_bio`)
SELECT (SELECT user_id FROM users WHERE username='demo_dr_maliha'), 'Dr. Maliha Chowdhury (Demo)', 'Gynecology', 'MBBS, FCPS (Obstetrics & Gynecology)', 11, 1100, 20, 12, 'Fictional demonstration profile. Not a real medical professional.' FROM DUAL WHERE @seed = 1;

SET @d5 := (SELECT d.doctor_id FROM doctors d JOIN users u ON u.user_id=d.user_id WHERE u.username='demo_dr_maliha');

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d5, 1, '15:00:00', '19:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '17:00:00', '17:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d5, 2, '15:00:00', '19:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '17:00:00', '17:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d5, 4, '15:00:00', '19:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '17:00:00', '17:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedules` (`doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`)
SELECT @d5, 6, '15:00:00', '19:00:00', 10, 1, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_breaks` (`schedule_id`, `break_start`, `break_end`)
SELECT LAST_INSERT_ID(), '17:00:00', '17:20:00' FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_schedule_exceptions` (`doctor_id`, `exception_type`, `start_date`, `end_date`, `start_time`, `end_time`, `reason`, `created_by`)
SELECT @d5, 'special_hours', DATE_ADD(CURDATE(), INTERVAL 3 DAY), DATE_ADD(CURDATE(), INTERVAL 3 DAY), '10:00:00', '12:00:00', 'Demo special hours', @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `doctor_daily_limits` (`doctor_id`, `limit_date`, `max_appointments`, `created_by`)
SELECT @d5, DATE_ADD(CURDATE(), INTERVAL 4 DAY), 6, @admin FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Ayesha Rahman (Demo 01)', '1960-01-01', 'female', '01000000001', 'demo.patient01@example.test', 'Fictional demo address 01, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

SET @patient := LAST_INSERT_ID();

INSERT INTO `patient_change_history` (`patient_id`, `changed_by`, `field_name`)
SELECT @patient, @rec, 'address' FROM DUAL WHERE @seed = 1;

INSERT INTO `audit_logs` (`user_id`, `action`, `entity_type`, `entity_id`, `description`)
SELECT @rec, 'PATIENT_UPDATED', 'patient', @patient, 'Synthetic demo history entry; no actual patient update performed.' FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Mahmud Hasan (Demo 02)', '1967-02-02', 'male', '01000000002', 'demo.patient02@example.test', 'Fictional demo address 02, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

SET @patient := LAST_INSERT_ID();

INSERT INTO `patient_change_history` (`patient_id`, `changed_by`, `field_name`)
SELECT @patient, @rec, 'phone_number' FROM DUAL WHERE @seed = 1;

INSERT INTO `audit_logs` (`user_id`, `action`, `entity_type`, `entity_id`, `description`)
SELECT @rec, 'PATIENT_UPDATED', 'patient', @patient, 'Synthetic demo history entry; no actual patient update performed.' FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Rima Ahmed (Demo 03)', '1974-03-03', 'female', '01000000003', 'demo.patient03@example.test', 'Fictional demo address 03, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

SET @patient := LAST_INSERT_ID();

INSERT INTO `patient_change_history` (`patient_id`, `changed_by`, `field_name`)
SELECT @patient, @rec, 'address' FROM DUAL WHERE @seed = 1;

INSERT INTO `audit_logs` (`user_id`, `action`, `entity_type`, `entity_id`, `description`)
SELECT @rec, 'PATIENT_UPDATED', 'patient', @patient, 'Synthetic demo history entry; no actual patient update performed.' FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Rafi Islam (Demo 04)', '1981-04-04', 'male', '01000000004', 'demo.patient04@example.test', 'Fictional demo address 04, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

SET @patient := LAST_INSERT_ID();

INSERT INTO `patient_change_history` (`patient_id`, `changed_by`, `field_name`)
SELECT @patient, @rec, 'phone_number' FROM DUAL WHERE @seed = 1;

INSERT INTO `audit_logs` (`user_id`, `action`, `entity_type`, `entity_id`, `description`)
SELECT @rec, 'PATIENT_UPDATED', 'patient', @patient, 'Synthetic demo history entry; no actual patient update performed.' FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Samira Chowdhury (Demo 05)', '1988-05-05', 'female', '01000000005', 'demo.patient05@example.test', 'Fictional demo address 05, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

SET @patient := LAST_INSERT_ID();

INSERT INTO `patient_change_history` (`patient_id`, `changed_by`, `field_name`)
SELECT @patient, @rec, 'address' FROM DUAL WHERE @seed = 1;

INSERT INTO `audit_logs` (`user_id`, `action`, `entity_type`, `entity_id`, `description`)
SELECT @rec, 'PATIENT_UPDATED', 'patient', @patient, 'Synthetic demo history entry; no actual patient update performed.' FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Imran Rahman (Demo 06)', '1995-06-06', 'male', '01000000006', 'demo.patient06@example.test', 'Fictional demo address 06, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

SET @patient := LAST_INSERT_ID();

INSERT INTO `patient_change_history` (`patient_id`, `changed_by`, `field_name`)
SELECT @patient, @rec, 'phone_number' FROM DUAL WHERE @seed = 1;

INSERT INTO `audit_logs` (`user_id`, `action`, `entity_type`, `entity_id`, `description`)
SELECT @rec, 'PATIENT_UPDATED', 'patient', @patient, 'Synthetic demo history entry; no actual patient update performed.' FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Nabila Hasan (Demo 07)', '2002-07-07', 'female', '01000000007', 'demo.patient07@example.test', 'Fictional demo address 07, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

SET @patient := LAST_INSERT_ID();

INSERT INTO `patient_change_history` (`patient_id`, `changed_by`, `field_name`)
SELECT @patient, @rec, 'address' FROM DUAL WHERE @seed = 1;

INSERT INTO `audit_logs` (`user_id`, `action`, `entity_type`, `entity_id`, `description`)
SELECT @rec, 'PATIENT_UPDATED', 'patient', @patient, 'Synthetic demo history entry; no actual patient update performed.' FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Hasib Ahmed (Demo 08)', '2009-08-08', 'male', '01000000008', 'demo.patient08@example.test', 'Fictional demo address 08, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

SET @patient := LAST_INSERT_ID();

INSERT INTO `patient_change_history` (`patient_id`, `changed_by`, `field_name`)
SELECT @patient, @rec, 'phone_number' FROM DUAL WHERE @seed = 1;

INSERT INTO `audit_logs` (`user_id`, `action`, `entity_type`, `entity_id`, `description`)
SELECT @rec, 'PATIENT_UPDATED', 'patient', @patient, 'Synthetic demo history entry; no actual patient update performed.' FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Tania Islam (Demo 09)', '2016-09-09', 'female', '01000000009', 'demo.patient09@example.test', 'Fictional demo address 09, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Fahim Chowdhury (Demo 10)', '1961-10-10', 'male', '01000000010', 'demo.patient10@example.test', 'Fictional demo address 10, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Mitu Rahman (Demo 11)', '1968-11-11', 'female', '01000000011', 'demo.patient11@example.test', 'Fictional demo address 11, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Sajid Hasan (Demo 12)', '1975-12-12', 'male', '01000000012', 'demo.patient12@example.test', 'Fictional demo address 12, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Farzana Ahmed (Demo 13)', '1982-01-13', 'female', '01000000013', 'demo.patient13@example.test', 'Fictional demo address 13, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Nayeem Islam (Demo 14)', '1989-02-14', 'male', '01000000014', 'demo.patient14@example.test', 'Fictional demo address 14, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Rupa Chowdhury (Demo 15)', '1996-03-15', 'female', '01000000015', 'demo.patient15@example.test', 'Fictional demo address 15, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Rashed Rahman (Demo 16)', '2003-04-16', 'male', '01000000016', 'demo.patient16@example.test', 'Fictional demo address 16, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Jannat Hasan (Demo 17)', '2010-05-17', 'female', '01000000017', 'demo.patient17@example.test', 'Fictional demo address 17, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Siam Ahmed (Demo 18)', '2017-06-18', 'male', '01000000018', 'demo.patient18@example.test', 'Fictional demo address 18, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Lamia Islam (Demo 19)', '1962-07-19', 'female', '01000000019', 'demo.patient19@example.test', 'Fictional demo address 19, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Omar Chowdhury (Demo 20)', '1969-08-20', 'male', '01000000020', 'demo.patient20@example.test', 'Fictional demo address 20, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Ayesha Rahman (Demo 21)', '1976-09-21', 'female', '01000000021', 'demo.patient21@example.test', 'Fictional demo address 21, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Mahmud Hasan (Demo 22)', '1983-10-22', 'male', '01000000022', 'demo.patient22@example.test', 'Fictional demo address 22, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Rima Ahmed (Demo 23)', '1990-11-23', 'female', '01000000023', 'demo.patient23@example.test', 'Fictional demo address 23, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Rafi Islam (Demo 24)', '1997-12-24', 'male', '01000000024', 'demo.patient24@example.test', 'Fictional demo address 24, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Samira Chowdhury (Demo 25)', '2004-01-25', 'female', '01000000025', 'demo.patient25@example.test', 'Fictional demo address 25, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Imran Rahman (Demo 26)', '2011-02-26', 'male', '01000000026', 'demo.patient26@example.test', 'Fictional demo address 26, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Nabila Hasan (Demo 27)', '2018-03-27', 'female', '01000000027', 'demo.patient27@example.test', 'Fictional demo address 27, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Hasib Ahmed (Demo 28)', '1963-04-01', 'male', '01000000028', 'demo.patient28@example.test', 'Fictional demo address 28, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Tania Islam (Demo 29)', '1970-05-02', 'female', '01000000029', 'demo.patient29@example.test', 'Fictional demo address 29, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `patients` (`full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`)
SELECT 'Fahim Chowdhury (Demo 30)', '1977-06-03', 'male', '01000000030', 'demo.patient30@example.test', 'Fictional demo address 30, Dhaka', 'active', 'receptionist', @rec, @rec FROM DUAL WHERE @seed = 1;

INSERT INTO `audit_logs` (`user_id`, `action`, `entity_type`, `description`)
SELECT @admin, 'DEMO_DATA_IMPORTED', 'system', 'Synthetic demonstration data imported via SQL; not real clinical records.' FROM DUAL WHERE @seed = 1;

COMMIT;
SELECT IF(@seed=1,'Demo import requested; inspect counts and errors','Skipped: database is not admin-only or admin missing') AS demo_import_status;
SELECT role, status, COUNT(*) AS total FROM users GROUP BY role,status;
SELECT COUNT(*) AS patients FROM patients;
SELECT COUNT(*) AS doctors FROM doctors;
