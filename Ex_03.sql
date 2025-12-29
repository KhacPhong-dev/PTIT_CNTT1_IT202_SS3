CREATE TABLE Subject (
    subject_id INT AUTO_INCREMENT,
    subject_name VARCHAR(100) NOT NULL,
    credit INT NOT NULL,

    CONSTRAINT pk_subject PRIMARY KEY (subject_id),
    CONSTRAINT ck_subject_credit CHECK (credit > 0)
);
INSERT INTO Subject (subject_name, credit)
VALUES
('Cơ sở dữ liệu', 3),
('Lập trình C', 4),
('Cấu trúc dữ liệu', 3);
UPDATE Subject
SET credit = 5
WHERE subject_name = 'Lập trình C';
UPDATE Subject
SET subject_name = 'Hệ quản trị CSDL'
WHERE subject_id = 1;
SELECT *
FROM Subject;
