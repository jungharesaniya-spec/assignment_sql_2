CREATE TABLE Students (
    student_id serial PRIMARY KEY,
    first_name VARCHAR NOT NULL,
    last_name VARCHAR NOT NULL,
    email VARCHAR UNIQUE NOT NULL
);

INSERT INTO Students (student_id, first_name, last_name, email)
VALUES (1, 'Alexa', 'Chene', 'alexa.chene@example.com');

SELECT * FROM Students;


INSERT INTO Students (student_id, first_name, last_name, email) VALUES
(2, 'Jane', 'Smith', 'jane.smith@example.com'),
(3, 'Peter', 'Jones', 'peter.jones@example.com'),
(4, 'Mary', 'Brown', 'mary.brown@example.com'),
(5, 'David', 'Wilson', 'david.wilson@example.com'),
(6, 'Sarah', 'Davis', 'sarah.davis@example.com'),
(7, 'Michael', 'Miller', 'michael.miller@example.com'),
(8, 'Emily', 'Garcia', 'emily.garcia@example.com'),
(9, 'Chris', 'Rodriguez', 'chris.rodriguez@example.com'),
(10, 'Jessica', 'Martinez', 'jessica.martinez@example.com');

SELECT * FROM Students;


CREATE TABLE Courses (
    course_id serial PRIMARY KEY,
    course_name VARCHAR NOT NULL,
    instructor VARCHAR NOT NULL,
    credits INT NOT NULL
);


INSERT INTO Courses (course_id, course_name, instructor, credits) VALUES
(101, 'Introduction to SQL', 'Dr. Smith', 3),
(102, 'Data Structures', 'Prof. Johnson', 4),
(103, 'Web Development', 'Ms. Williams', 3),
(104, 'Algorithms', 'Dr. Davis', 4),
(105, 'Database Systems', 'Prof. Miller', 3),
(106, 'Operating Systems', 'Dr. Garcia', 4),
(107, 'Computer Networks', 'Ms. Rodriguez', 3),
(108, 'Artificial Intelligence', 'Dr. Brown', 4),
(109, 'Machine Learning', 'Prof. Wilson', 4),
(110, 'Software Engineering', 'Dr. Jones', 3);

select * from courses;



CREATE TABLE Enrollments (
    enrollment_id serial PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
	FOREIGN KEY (course_id) REFERENCES Courses(course_id);
);


INSERT INTO Enrollments (enrollment_id, student_id, course_id, enrollment_date) VALUES
(1, 1, 101, '2023-09-01'),
(2, 1, 102, '2023-09-01'),
(3, 2, 103, '2023-09-02'),
(4, 3, 101, '2023-09-03'),
(5, 4, 104, '2023-09-04'),
(6, 5, 105, '2023-09-05'),
(7, 6, 106, '2023-09-06'),
(8, 7, 107, '2023-09-07'),
(9, 8, 108, '2023-09-08'),
(10, 9, 109, '2023-09-09');

select * from enrollments;





