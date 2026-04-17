CREATE DATABASE elearning_online;
USE elearning_online;

CREATE TABLE student (
   student_id INT AUTO_INCREMENT PRIMARY KEY,
   fullname VARCHAR(50) NOT NULL,
   dob DATE NOT NULL,
   email VARCHAR(100) UNIQUE
);

CREATE TABLE teacher(
   teacher_id INT AUTO_INCREMENT PRIMARY KEY,
   teachername VARCHAR(50) NOT NULL,
   email VARCHAR(100) UNIQUE
);
CREATE TABLE course (
  course_id INT AUTO_INCREMENT PRIMARY KEY,
  course_name VARCHAR(100) NOT NULL,
  teacher_id INT,
  description VARCHAR(150),
  session SMALLINT NOT NULL DEFAULT 1,
  FOREIGN KEY (teacher_id) REFERENCES teacher(teacher_id)
);

CREATE TABLE enrollment(
  enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT,
  course_id INT,
  enroll_date DATE DEFAULT CURRENT_DATE,
  UNIQUE(student_id, course_id),
  FOREIGN KEY(student_id) REFERENCES student(student_id),
  FOREIGN KEY(course_id) REFERENCES course(course_id)
);

CREATE TABLE score(
  score_id INT AUTO_INCREMENT PRIMARY KEY,
  mid_score DECIMAL(4,2) CHECK (mid_score BETWEEN 0 AND 10),
  final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
  student_id INT,
  course_id INT,
  UNIQUE(student_id, course_id),
  FOREIGN KEY (student_id) REFERENCES student(student_id),
  FOREIGN KEY(course_id) REFERENCES course(course_id)
);
INSERT INTO student(fullname, dob, email) VALUES
('Nguyen Van A', '2003-01-10', 'a@gmail.com'),
('Tran Thi B', '2003-05-12', 'b@gmail.com'),
('Le Van C', '2002-09-21', 'c@gmail.com'),
('Pham Thi D', '2003-11-02', 'd@gmail.com'),
('Hoang Van E', '2002-07-15', 'e@gmail.com');
INSERT INTO teacher(teachername, email) VALUES
('Nguyen Van T1', 't1@gmail.com'),
('Tran Van T2', 't2@gmail.com'),
('Le Van T3', 't3@gmail.com'),
('Pham Van T4', 't4@gmail.com'),
('Hoang Van T5', 't5@gmail.com');
INSERT INTO course(course_name, teacher_id, description, session) VALUES
('SQL Basic', 1, 'Hoc SQL co ban', 20),
('Java Core', 2, 'Lap trinh Java', 25),
('Python', 3, 'Lap trinh Python', 30),
('Web HTML', 4, 'Thiet ke web', 15),
('Data Analysis', 5, 'Phan tich du lieu', 35);
INSERT INTO enrollment(student_id, course_id) VALUES
(1,1),
(1,2),
(2,1),
(3,3),
(4,4),
(5,5);
INSERT INTO score(mid_score, final_score, student_id, course_id) VALUES
(7.5, 8.0, 1,1),
(6.0, 7.0, 1,2),
(8.0, 9.0, 2,1),
(5.5, 6.5, 3,3),
(9.0, 9.5, 4,4);
-- cập nhật email sinh viên
UPDATE student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

UPDATE course
SET description = 'SQL nang cao'
WHERE course_id = 1;

UPDATE score
SET final_score = 9.0
WHERE student_id = 1 AND course_id = 1;

DELETE FROM enrollment
WHERE enrollment_id = 6;

DELETE FROM score
WHERE student_id = 5 AND course_id = 5;

SELECT * FROM student;

SELECT * FROM teacher;

SELECT * FROM course;

SELECT * FROM enrollment;

SELECT * FROM score;