CREATE DATABASE student_rating;

\c student_rating;

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    group_name VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE activity_types (
    type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL,
    base_points INTEGER NOT NULL,
    category VARCHAR(50),
    description TEXT
);

CREATE TABLE rating_log (
    log_id SERIAL PRIMARY KEY,
    student_id INTEGER REFERENCES students(student_id),
    activity_type_id INTEGER REFERENCES activity_types(type_id),
    points_earned INTEGER NOT NULL,
    activity_date DATE NOT NULL,
    description TEXT,
    source_system VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE academic_grades (
    grade_id SERIAL PRIMARY KEY,
    student_id INTEGER REFERENCES students(student_id),
    subject VARCHAR(100) NOT NULL,
    grade INTEGER,
    assignment_type VARCHAR(50),
    date DATE NOT NULL
);

CREATE TABLE events_participation (
    event_id SERIAL PRIMARY KEY,
    student_id INTEGER REFERENCES students(student_id),
    event_name VARCHAR(200) NOT NULL,
    event_type VARCHAR(50),
    participation_type VARCHAR(50),
    award_level VARCHAR(50),
    date DATE NOT NULL
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    student_id INTEGER REFERENCES students(student_id),
    project_name VARCHAR(200) NOT NULL,
    project_type VARCHAR(50),
    role VARCHAR(100),
    status VARCHAR(50),
    complexity VARCHAR(50),
    date_completed DATE
);

INSERT INTO activity_types (type_name, base_points, category, description) VALUES
("Сдача лабы на 5", 10, "academic", "Выполнение лабораторной работы"),
("Курсовой проект", 50, "academic", "Защита курсового проекта"),
("Исследовательская работа", 60, "academic", "Научная работа по IT"),
("Победа в хакатоне", 100, "event", "Первое место в хакатоне"),
("Участие в олимпиаде", 20, "event", "Участие в чемпионате по программированию"),