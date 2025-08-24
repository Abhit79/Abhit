-- Step 1: Create Database
CREATE DATABASE learnx_academy;
GO

USE learnx_academy;
GO

-- Step 2: Users Table
CREATE TABLE users (
    id INT IDENTITY(1,1) PRIMARY KEY,
    username NVARCHAR(100) NOT NULL UNIQUE,
    email NVARCHAR(150) NOT NULL UNIQUE,
    password_hash NVARCHAR(255) NOT NULL,
    role NVARCHAR(20) NOT NULL DEFAULT 'Student',
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);
GO

-- Step 3: Courses Table
CREATE TABLE courses (
    id INT IDENTITY(1,1) PRIMARY KEY,
    title NVARCHAR(200) NOT NULL,
    description NVARCHAR(MAX),
    instructor NVARCHAR(100),
    duration NVARCHAR(50),
    documentation_path NVARCHAR(255),
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);
GO

-- Step 4: Enrollments Table
CREATE TABLE enrollments (
    id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NOT NULL,
    course_id INT NOT NULL,
    progress INT NOT NULL DEFAULT 0,
    is_completed BIT NOT NULL DEFAULT 0,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);
GO

-- Step 5: Insert a default admin user (example, replace with real hash)
INSERT INTO users (username, email, password_hash, role)
VALUES (
    'admin',
    'admin@learnx.com',
    HASHBYTES('SHA2_256', CONVERT(VARBINARY(256), 'admin123')), -- Example hash
    'Admin'
);
GO

-- Step 6: Insert a sample course
INSERT INTO courses (title, description, instructor)
VALUES (
    'HTML Basics',
    'Learn the basics of HTML',
    'John Doe'
);
GO

-- Step 7: Insert a sample enrollment (optional example)
-- INSERT INTO enrollments (user_id, course_id, progress, is_completed)
-- VALUES (1, 1, 0, 0);
-- GO

-- Step 8: Basic dashboard queries

-- Total users
SELECT COUNT(*) AS total_users FROM users;

-- Total admins
SELECT COUNT(*) AS total_admins FROM users WHERE role = 'Admin';

-- Total courses
SELECT COUNT(*) AS total_courses FROM courses;

-- Enrollment counts by course
SELECT 
    c.title,
    COUNT(e.user_id) AS enrolled_users
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.title;
GO
