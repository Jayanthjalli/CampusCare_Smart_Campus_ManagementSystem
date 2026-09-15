CREATE DATABASE IF NOT EXISTS campuscare;
USE campuscare;

-- Run this only if these base tables do not already exist.
CREATE TABLE IF NOT EXISTS attendance_records (
  attendance_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  course_id INT NOT NULL,
  class_date DATE NOT NULL,
  present BOOLEAN NOT NULL DEFAULT FALSE,
  UNIQUE KEY uq_attendance (student_id, course_id, class_date)
);
