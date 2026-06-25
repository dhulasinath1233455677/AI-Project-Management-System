CREATE DATABASE IF NOT EXISTS `project_management`;
USE `project_management`;

CREATE TABLE IF NOT EXISTS `users` (
    `user_id` INT AUTO_INCREMENT PRIMARY KEY,
    `full_name` VARCHAR(100) NOT NULL,
    `email` VARCHAR(100) NOT NULL UNIQUE,
    `password` VARCHAR(255) NOT NULL,
    `role` ENUM('Admin','Member') NOT NULL,
    `department` VARCHAR(100) DEFAULT NULL,
    `skills` VARCHAR(255) DEFAULT NULL,
    `availability` VARCHAR(50) DEFAULT 'Available',
    `current_workload` INT DEFAULT 0
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `projects` (
    `project_id` INT AUTO_INCREMENT PRIMARY KEY,
    `project_name` VARCHAR(100) NOT NULL,
    `description` TEXT DEFAULT NULL,
    `status` ENUM('Planning','Active','Completed') DEFAULT 'Planning',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `tasks` (
    `task_id` INT AUTO_INCREMENT PRIMARY KEY,
    `project_id` INT NOT NULL,
    `task_name` VARCHAR(150) NOT NULL,
    `description` TEXT DEFAULT NULL,
    `complexity` ENUM('Easy','Medium','Hard') NOT NULL DEFAULT 'Medium',
    `priority` ENUM('Low','Medium','High') NOT NULL DEFAULT 'Medium',
    `required_skill` VARCHAR(100) NOT NULL,
    `estimated_hours` INT DEFAULT 8,
    `deadline` DATE DEFAULT NULL,
    `status` ENUM('Pending','In Progress','Completed') NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (`project_id`) REFERENCES `projects`(`project_id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `task_assignments` (
    `assignment_id` INT AUTO_INCREMENT PRIMARY KEY,
    `task_id` INT NOT NULL,
    `user_id` INT NOT NULL,
    `assigned_by` INT NOT NULL,
    `assigned_date` DATETIME NOT NULL,
    `ai_recommended` BOOLEAN DEFAULT FALSE,
    `recommendation_reason` LONGTEXT DEFAULT NULL,
    FOREIGN KEY (`task_id`) REFERENCES `tasks`(`task_id`) ON DELETE CASCADE,
    FOREIGN KEY (`user_id`) REFERENCES `users`(`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `notifications` (
    `notification_id` INT AUTO_INCREMENT PRIMARY KEY,
    `user_id` INT NOT NULL,
    `title` VARCHAR(100) NOT NULL,
    `message` TEXT NOT NULL,
    `is_read` TINYINT(1) DEFAULT 0,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (`user_id`) REFERENCES `users`(`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB;
