-- Self Care Tracker Database Schema
-- MySQL Database Setup

-- Create Database
CREATE DATABASE IF NOT EXISTS selfcare_db;
USE selfcare_db;

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    profile_image VARCHAR(255) DEFAULT NULL,
    date_joined TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    theme_preference ENUM('light', 'dark') DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE,
    INDEX idx_email (email)
);

-- Main Entries Table (Enhanced)
CREATE TABLE IF NOT EXISTS entries (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    entry_date DATE NOT NULL,
    water_intake_ml INT DEFAULT 0,
    sleep_hours DECIMAL(3,1) DEFAULT 0,
    exercise_minutes INT DEFAULT 0,
    meditation_minutes INT DEFAULT 0,
    mood ENUM('very_sad', 'sad', 'neutral', 'happy', 'very_happy') DEFAULT 'neutral',
    notes TEXT,
    energy_level INT DEFAULT 5 CHECK (energy_level BETWEEN 1 AND 10),
    stress_level INT DEFAULT 5 CHECK (stress_level BETWEEN 1 AND 10),
    productivity_score INT DEFAULT 5 CHECK (productivity_score BETWEEN 1 AND 10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_date (user_id, entry_date),
    INDEX idx_user_date (user_id, entry_date)
);

-- Goals Table
CREATE TABLE IF NOT EXISTS goals (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    goal_type ENUM('water', 'sleep', 'exercise', 'meditation', 'custom') NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    target_value DECIMAL(10,2) NOT NULL,
    unit VARCHAR(50) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_active (user_id, is_active)
);

-- Streaks Table
CREATE TABLE IF NOT EXISTS streaks (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    streak_type ENUM('water', 'sleep', 'exercise', 'meditation', 'daily_entry') NOT NULL,
    current_streak INT DEFAULT 0,
    longest_streak INT DEFAULT 0,
    last_activity_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_streak (user_id, streak_type)
);

-- Reminders Table
CREATE TABLE IF NOT EXISTS reminders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    reminder_type ENUM('water', 'exercise', 'meditation', 'sleep', 'custom') NOT NULL,
    title VARCHAR(200) NOT NULL,
    message TEXT,
    reminder_time TIME NOT NULL,
    days_of_week VARCHAR(20) DEFAULT '1,2,3,4,5,6,7', -- 1=Monday, 7=Sunday
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_active_reminders (user_id, is_active)
);

-- Achievements Table
CREATE TABLE IF NOT EXISTS achievements (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    achievement_type VARCHAR(100) NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    earned_date DATE NOT NULL,
    points INT DEFAULT 0,
    badge_icon VARCHAR(100),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_date (user_id, earned_date)
);

-- Custom Activities Table
CREATE TABLE IF NOT EXISTS custom_activities (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    activity_name VARCHAR(100) NOT NULL,
    unit VARCHAR(50) DEFAULT 'times',
    icon VARCHAR(100) DEFAULT 'activity',
    color VARCHAR(7) DEFAULT '#007bff',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_active_activities (user_id, is_active)
);

-- Custom Activity Entries Table
CREATE TABLE IF NOT EXISTS custom_activity_entries (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    activity_id INT NOT NULL,
    entry_date DATE NOT NULL,
    value DECIMAL(10,2) NOT NULL,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (activity_id) REFERENCES custom_activities(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_activity_date (user_id, activity_id, entry_date)
);

-- Insert sample data for testing
INSERT INTO users (name, email, password_hash) VALUES 
('Demo User', 'demo@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f'); -- password: secret123

-- Insert sample goals
INSERT INTO goals (user_id, goal_type, title, description, target_value, unit, start_date) VALUES
(1, 'water', 'Daily Water Intake', 'Drink enough water daily', 2000, 'ml', CURDATE()),
(1, 'exercise', 'Daily Exercise', 'Exercise regularly', 30, 'minutes', CURDATE()),
(1, 'sleep', 'Good Sleep', 'Get adequate sleep', 8, 'hours', CURDATE());

-- Initialize streaks
INSERT INTO streaks (user_id, streak_type) VALUES
(1, 'water'), (1, 'sleep'), (1, 'exercise'), (1, 'meditation'), (1, 'daily_entry');

-- Sample reminders
INSERT INTO reminders (user_id, reminder_type, title, message, reminder_time) VALUES
(1, 'water', 'Drink Water', 'Time to hydrate! Drink a glass of water.', '09:00:00'),
(1, 'water', 'Water Break', 'Another hydration reminder!', '15:00:00'),
(1, 'exercise', 'Exercise Time', 'Time for your daily workout!', '18:00:00'),
(1, 'meditation', 'Meditation', 'Take a moment to meditate and relax.', '20:00:00');

-- Sample custom activities
INSERT INTO custom_activities (user_id, activity_name, unit, icon, color) VALUES
(1, 'Reading', 'pages', 'book', '#28a745'),
(1, 'Vitamin D', 'tablets', 'pill', '#ffc107'),
(1, 'Social Time', 'hours', 'users', '#17a2b8');