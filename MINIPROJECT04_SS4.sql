CREATE DATABASE MINIPROJECT04;
USE MINIPROJECT04;

CREATE TABLE Student(
	student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100),
    student_date DATE ,
    email VARCHAR(200) NOT NULL UNIQUE
);

CREATE TABLE Teacher (
	teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name VARCHAR(100),
    email VARCHAR(200) NOT NULL UNIQUE
);

CREATE TABLE COURSE (
	course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    descriptions TEXT ,
    total_session INT CHECK (total_session > 0),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Teacher(teacher_id)
);

CREATE TABLE Enrollment(
	student_id INT,
    course_id INT,
    enroll_date DATE,
	PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Score(
	student_id INT,
    course_id INT,
    midterm_score FLOAT CHECK (midterm_score BETWEEN 0 AND 10),
    final_score FLOAT CHECK (final_score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id, course_id)
	REFERENCES Enrollment(student_id, course_id)
);

INSERT INTO Student (student_name, student_date, email)
VALUES ( 'Nguyen Van A', '2003-05-10', 'a@gmail.com'),
       ( 'Nguyen Van B', '2003-07-15', 'b@gmail.com'),
       ( 'Nguyen Van C', '2003-12-10', 'c@gmail.com'),
       ( 'Nguyen Van D', '2003-11-4', 'd@gmail.com'),
       ( 'Nguyen Van E', '2003-03-7', 'e@gmail.com');

INSERT INTO COURSE (course_name, descriptions, total_session, instructor_id)
VALUES ( 'SQL cơ bản', 'Học SQL từ đầu', 20, 1),
       ( 'Java cơ bản', 'Lập trình Java',25, 2 ),
       ( 'Python', 'Python cho người mới',30, 3),
       ( 'Web', 'HTML CSS JS',15, 4),
       ( 'Database nâng cao', 'SQL nâng cao',20, 1 );

INSERT INTO Teacher (teacher_name, email)
VALUES ( 'Trầnn Văn B', 'vb@gmail.com'),
	   ( 'Trầnn Văn C', 'vc@gmail.com'),
       ( 'Trầnn Văn D', 'vd@gmail.com'),
       ( 'Trầnn Văn E', 've@gmail.com'),
       ( 'Trầnn Văn F', 'vf@gmail.com');
       
UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

UPDATE Course
SET descriptions = 'Updated description'
WHERE course_id = 6;

UPDATE Score
SET final_score = 9.0
WHERE student_id = 1 AND course_id = 4;
	
DELETE FROM Enrollment
WHERE student_id = 1 AND course_id = 3;

DELETE FROM Score
WHERE student_id = 1 AND course_id =5;

SELECT * FROM Student;
SELECT * FROM Teacher;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Score;