-- Step 1: Create Database
CREATE DATABASE lms;
drop table courses

USE lms;

drop 

-- Step 2: Users Table
CREATE TABLE users (
    id INT IDENTITY(1,1) PRIMARY KEY,
    username NVARCHAR(100) NOT NULL UNIQUE,
    email NVARCHAR(150) NOT NULL UNIQUE,
    password NVARCHAR(255) NOT NULL,
    role NVARCHAR(20) NOT NULL DEFAULT 'User',
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

DELETE FROM users
WHERE username = 'teacher';

select * from courses

UPDATE users
SET role = 'User'
WHERE username = 'shekhar';

select*from users


-- Step 3: Courses Table
CREATE TABLE courses (
    id INT IDENTITY(1,1) PRIMARY KEY,
    title NVARCHAR(200) NOT NULL,
    description NVARCHAR(MAX),
    instructor NVARCHAR(100),
    duration NVARCHAR(50),
    DocumentationPath NVARCHAR(255),
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);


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

DELETE FROM users
WHERE username = 'admin';

INSERT INTO users (username, email, password, role)
VALUES (
    'admin',
    'admin@learnx.com',
    '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9',
    'Admin'
);

 

-- Step 6: Insert a sample course
INSERT INTO courses (title, description, instructor)
VALUES (
    'HTML Basics',
    'Learn the basics of HTML',
    'John Doe'
);

s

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
GROUP BY c.title;
GO
