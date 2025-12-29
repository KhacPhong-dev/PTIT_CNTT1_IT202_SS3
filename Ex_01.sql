CREATE DATABASE Ex_01;
USE Ex_01;
CREATE TABLE Student (
    student_id INT AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100),

    CONSTRAINT pk_student PRIMARY KEY (student_id),
    CONSTRAINT uq_student_email UNIQUE (email)
);
INSERT INTO Student (full_name, date_of_birth, email)
VALUES
('Nguyễn Văn An', '2003-05-12', 'an.nguyen@example.com'),
('Trần Thị Bình', '2002-11-20', 'binh.tran@example.com'),
('Lê Minh Cường', '2003-02-08', 'cuong.le@example.com');
SELECT * 
FROM Student;
SELECT student_id, full_name
FROM Student;
