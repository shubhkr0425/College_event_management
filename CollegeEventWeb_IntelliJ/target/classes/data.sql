CREATE DATABASE IF NOT EXISTS college_event;
USE college_event;

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('STUDENT', 'TEACHER') NOT NULL,
    enabled BOOLEAN DEFAULT TRUE
);

-- Events table
CREATE TABLE IF NOT EXISTS events (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    date VARCHAR(50) NOT NULL,
    location VARCHAR(100) NOT NULL,
    description TEXT
);

-- Event registrations table
CREATE TABLE IF NOT EXISTS event_registrations (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    event_id BIGINT NOT NULL,
    user_id INT NOT NULL,
    department VARCHAR(100),
    year VARCHAR(50),
    phone VARCHAR(15),
    skills TEXT,
    expectations TEXT,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_registration (event_id, user_id)
);

-- Insert sample data
INSERT IGNORE INTO users (name, email, password, role, enabled) VALUES
('John Doe', 'john@college.com', 'password123', 'STUDENT', true),
('Jane Smith', 'jane@college.com', 'password123', 'TEACHER', true),
('Mike Johnson', 'mike@college.com', 'password123', 'STUDENT', true);

INSERT IGNORE INTO events (name, date, location, description) VALUES
('Tech Fest 2024', '2024-03-15', 'Main Auditorium', 'Annual technology festival with workshops and competitions'),
('Cultural Night', '2024-03-20', 'College Ground', 'An evening of music, dance and cultural performances'),
('Sports Day', '2024-03-25', 'Sports Complex', 'Inter-department sports competitions');

-- Sample registrations
INSERT IGNORE INTO event_registrations (event_id, user_id, department, year, phone, skills, expectations) VALUES
(1, 1, 'Computer Science', 'Third Year', '9876543210', 'Java, Web Development', 'Learn new technologies and network with professionals'),
(1, 3, 'Electronics', 'Second Year', '9876543211', 'Python, IoT', 'Gain hands-on experience in IoT projects');