CREATE DATABASE StudentRepo;

USE StudentRepo;

CREATE TABLE Student(
ID INT PRIMARY KEY,
NAME VARCHAR(50) NOT NULL,
CLASS VARCHAR(20) NOT NULL,
MARK INT NOT NULL, 
GENDER VARCHAR(10) NOT NULL 
);

INSERT INTO Student VALUES
(1,'John Deo','Four',75,'female'),
(2,'Max Ruin','Three',85,'male'),
(3,'Arnold','Three',55,'male'),
(4,'Krish Star','Four',60,'female'),
(5,'John Mike','Four',60,'female'),
(6,'Alex John','Four',55,'male'),
(7,'My John Rob','Five',78,'male'),
(8,'Asruid','Five',85,'male'),
(9,'Tes Qry','Six',78,'female'),
(10,'Big John','Four',55,'female');

SELECT * FROM Student;
UPDATE Student
SET MARK = 70
WHERE NAME = 'Arnold';

DELETE FROM Student
WHERE ID = 9;

SELECT * FROM Student
ORDER BY MARK ASC;

SELECT * FROM Student
WHERE GENDER = 'female';

SELECT COUNT(*) FROM Student
WHERE GENDER = 'female';

SELECT * FROM Student
ORDER BY MARK ASC
LIMIT 1;

CREATE TABLE student2 (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    age INT,
    marks INT
);

-- 1️⃣ Single record (way to comment in sql)
INSERT INTO student2 VALUES (1,'Amit','CSE',20,75);

-- 2️⃣ Multiple records
INSERT INTO student2 VALUES
(2,'Ravi','ECE',21,68),
(3,'Neha','CSE',19,82),
(4,'Pooja','MECH',22,NULL);

-- 3️⃣ Without marks 
INSERT INTO student2 (student_id,name,department,age)
VALUES (5,'Suman','IT',20);

-- 4️⃣ Only id, name, department
INSERT INTO student2 (student_id,name,department)
VALUES (6,'Rahul','CSE');

-- 5️⃣ Marks > 80
INSERT INTO student2 VALUES (7,'Ankit','CSE',21,90);

SELECT * FROM student2;
SELECT name, department FROM student2;
SELECT * FROM student2 WHERE department='CSE';
SELECT * FROM student2 WHERE marks > 70;
SELECT * FROM student2 WHERE age BETWEEN 18 AND 22;
SELECT * FROM student2 ORDER BY marks DESC;
SELECT COUNT(*) FROM student2;

UPDATE student2 SET marks=85 WHERE student_id=1;
UPDATE student2 SET marks=marks+5;
UPDATE student2 SET department='IT' WHERE name='Ravi';
UPDATE student2 SET marks=0 WHERE marks IS NULL;
UPDATE student2 SET age=23 WHERE department='ECE';

-- assignments day 1 sql
CREATE TABLE members (
    member_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 18)
);

CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(50) NOT NULL,
    price INT CHECK (price > 0)
);

CREATE TABLE issue_records (
    issue_id INT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    issue_date DATE NOT NULL,

    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);

CREATE DATABASE LibraryDB;
USE LibraryDB;

ALTER TABLE members
ADD phone VARCHAR(10);

DROP TABLE issue_records;

INSERT INTO members (member_id, name, email, age) VALUES
(1, 'Rohit', 'rohit@gmail.com', 21),
(2, 'Anjali', 'anjali@gmail.com', 22);
INSERT INTO members (member_id, name, email, age) VALUES
(3, 'Ravi', 'ravi@gmail.com', 23);

DELETE FROM members WHERE member_id = 1;

INSERT INTO members (member_id, name, email, age)
VALUES (1, 'Rohit', 'rohit@gmail.com', 21);

SELECT * FROM members;

INSERT INTO books VALUES
(101, 'Java Basics', 'James Gosling', 500),
(102, 'SQL Mastery', 'Oracle', 400);

INSERT INTO issue_records VALUES
(1, 1, 101, '2025-12-16');

UPDATE members
SET age = 23
WHERE member_id = 1;

UPDATE books
SET price = price + 50;

DELETE FROM members
WHERE member_id = 2;

