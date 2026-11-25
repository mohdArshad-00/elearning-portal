-- E-Learning Portal Database Schema & Seed Data (MySQL 8+)
CREATE DATABASE IF NOT EXISTS elearning_portal
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE elearning_portal;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS certificates;
DROP TABLE IF EXISTS lecture_progress;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS lectures;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. Users Table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(64) NOT NULL,
    role ENUM('ADMIN', 'INSTRUCTOR', 'STUDENT') NOT NULL DEFAULT 'STUDENT',
    bio TEXT,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Categories Table
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(80) NOT NULL UNIQUE,
    description VARCHAR(255)
);

-- 3. Courses Table
CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    category_id INT NOT NULL,
    instructor_id INT NOT NULL,
    level ENUM('Beginner', 'Intermediate', 'Advanced') NOT NULL DEFAULT 'Beginner',
    duration_hours INT NOT NULL DEFAULT 1,
    thumbnail_url VARCHAR(255),
    published BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_course_category FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT,
    CONSTRAINT fk_course_instructor FOREIGN KEY (instructor_id) REFERENCES users(id) ON DELETE CASCADE
);

-- 4. Lectures Table
CREATE TABLE lectures (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    content TEXT NOT NULL,
    video_url VARCHAR(255),
    duration_minutes INT NOT NULL DEFAULT 10,
    order_index INT NOT NULL DEFAULT 1,
    CONSTRAINT fk_lecture_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

-- 5. Enrollments Table
CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrolled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    progress_percent INT NOT NULL DEFAULT 0,
    completed BOOLEAN NOT NULL DEFAULT FALSE,
    completed_at TIMESTAMP NULL,
    UNIQUE KEY uk_student_course (student_id, course_id),
    CONSTRAINT fk_enroll_student FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_enroll_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

-- 6. Lecture Progress Table
CREATE TABLE lecture_progress (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    lecture_id INT NOT NULL,
    completed BOOLEAN NOT NULL DEFAULT TRUE,
    completed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_student_lecture (student_id, lecture_id),
    CONSTRAINT fk_prog_student FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_prog_lecture FOREIGN KEY (lecture_id) REFERENCES lectures(id) ON DELETE CASCADE
);

-- 7. Certificates Table
CREATE TABLE certificates (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    certificate_code VARCHAR(50) NOT NULL UNIQUE,
    issued_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_cert_student_course (student_id, course_id),
    CONSTRAINT fk_cert_student FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_cert_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

-- ==========================================
-- SEED DATA (All demo accounts use password: password123)
-- ==========================================
INSERT INTO users (full_name, email, password_hash, role, bio, active) VALUES
('System Admin', 'admin@elearning.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', 'ADMIN', 'Portal Administrator', TRUE),
('Dr. Aarav Sharma', 'instructor@elearning.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', 'INSTRUCTOR', 'Senior Java Architect with 12+ years of enterprise backend experience.', TRUE),
('Priya Nair', 'priya.instructor@elearning.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', 'INSTRUCTOR', 'Database Engineer and Frontend Specialist.', TRUE),
('Rohan Verma', 'student@elearning.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', 'STUDENT', 'Computer Science undergraduate passionate about Java web development.', TRUE),
('Ananya Gupta', 'ananya@elearning.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', 'STUDENT', 'Aspiring full-stack developer.', TRUE);

INSERT INTO categories (name, description) VALUES
('Java & Backend', 'Core Java, Servlets, JSP, JDBC, and server-side architecture'),
('Web Development', 'HTML5, CSS3, JavaScript, and Bootstrap 5 responsive UI design'),
('Databases & SQL', 'MySQL schema design, indexing, joins, and query optimization'),
('Software Architecture', 'MVC patterns, clean code, and enterprise design principles');

INSERT INTO courses (title, description, category_id, instructor_id, level, duration_hours, thumbnail_url, published) VALUES
('Core Java & OOP Mastery', 'Master Java 17 fundamentals, Object-Oriented Programming, Collections, Exception Handling, and Streams through practical projects.', 1, 2, 'Beginner', 14, 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=600', TRUE),
('Java Servlets, JSP & Pure MVC', 'Build enterprise-ready web applications on Apache Tomcat 11 using Jakarta Servlets, JSP, JSTL, Filters, and DAO design patterns.', 1, 2, 'Intermediate', 18, 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=600', TRUE),
('MySQL & JDBC Deep Dive', 'Learn relational database modeling, complex SQL joins, transactions, PreparedStatements, and connection management in Java.', 3, 3, 'Intermediate', 12, 'https://images.unsplash.com/photo-1544383835-bda2bc66a55d?w=600', TRUE),
('Modern Bootstrap 5 & JavaScript', 'Design responsive, accessible web interfaces using Bootstrap 5 grid system, components, and vanilla ES6 JavaScript.', 2, 3, 'Beginner', 10, 'https://images.unsplash.com/photo-1507721999472-8ed4421c4af2?w=600', TRUE);

INSERT INTO lectures (course_id, title, content, video_url, duration_minutes, order_index) VALUES
(1, 'Introduction to JVM, JDK & Setup', 'Understand how the Java Virtual Machine executes bytecode, configure JDK 17 in Eclipse IDE, and write your first class.', 'https://www.youtube.com/embed/eIrMbAQSU34', 15, 1),
(1, 'Classes, Objects & Encapsulation', 'Explore constructors, access modifiers, getters/setters, and why encapsulation keeps your domain models clean.', 'https://www.youtube.com/embed/eIrMbAQSU34', 22, 2),
(1, 'Inheritance, Polymorphism & Interfaces', 'Design flexible hierarchies using abstract classes, method overriding, and interface contracts.', 'https://www.youtube.com/embed/eIrMbAQSU34', 28, 3),

(2, 'Servlet Lifecycle & Jakarta EE 11', 'Deep dive into init(), service(), doGet(), doPost(), and destroy() inside Apache Tomcat 11.', 'https://www.youtube.com/embed/OuBUUkQfBYM', 20, 1),
(2, 'JSP, EL & JSTL Core Tags', 'Render dynamic HTML safely using Expression Language and JSTL without writing raw scriptlets.', 'https://www.youtube.com/embed/OuBUUkQfBYM', 25, 2),
(2, 'Authentication Filters & Sessions', 'Protect routes with Jakarta Servlet Filters, HttpSession management, and role-based access control.', 'https://www.youtube.com/embed/OuBUUkQfBYM', 30, 3),

(3, 'Database Normalization & Foreign Keys', 'Structure tables in 3NF and enforce referential integrity with MySQL foreign key constraints.', 'https://www.youtube.com/embed/7S_tz1z_5bA', 18, 1),
(3, 'JDBC PreparedStatements & DAO Pattern', 'Prevent SQL injection and isolate persistence logic into clean Data Access Object classes.', 'https://www.youtube.com/embed/7S_tz1z_5bA', 24, 2),

(4, 'Bootstrap 5 Grid & Utilities', 'Build mobile-first layouts using containers, rows, columns, and spacing utility classes.', 'https://www.youtube.com/embed/4sosXZsdy-s', 16, 1),
(4, 'Interactive Components & DOM Events', 'Wire up modals, alerts, and client-side form validation with vanilla JavaScript.', 'https://www.youtube.com/embed/4sosXZsdy-s', 20, 2);

-- Seed Enrollment & Progress for demo student (Rohan Verma, id=4)
INSERT INTO enrollments (student_id, course_id, progress_percent, completed, completed_at) VALUES
(4, 1, 100, TRUE, NOW()),
(4, 2, 33, FALSE, NULL);

INSERT INTO lecture_progress (student_id, lecture_id, completed) VALUES
(4, 1, TRUE),
(4, 2, TRUE),
(4, 3, TRUE),
(4, 4, TRUE);

INSERT INTO certificates (student_id, course_id, certificate_code) VALUES
(4, 1, 'ELP-2026-JAVA-0001');
