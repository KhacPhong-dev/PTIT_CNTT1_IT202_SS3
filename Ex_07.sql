CREATE DATABASE Ex07;
USE Ex_07;
CREATE TABLE SinhVien (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL,
    gender CHAR(1) NOT NULL CHECK (gender IN ('M','F')),
    email VARCHAR(100),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE MonHoc (
    subject_id INT PRIMARY KEY AUTO_INCREMENT,
    subject_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    description VARCHAR(255)
);
CREATE TABLE DangKy (
    register_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    semester VARCHAR(10) NOT NULL,
    register_date DATE DEFAULT (CURRENT_DATE),

    CONSTRAINT fk_dk_sv FOREIGN KEY (student_id)
        REFERENCES SinhVien(student_id),

    CONSTRAINT fk_dk_mh FOREIGN KEY (subject_id)
        REFERENCES MonHoc(subject_id)
);
ALTER TABLE SinhVien
ADD phone VARCHAR(15);
ALTER TABLE SinhVien
ADD CONSTRAINT uq_sv_email UNIQUE (email);
ALTER TABLE DangKy
MODIFY semester VARCHAR(20);
ALTER TABLE MonHoc
ADD CONSTRAINT chk_credits CHECK (credits > 0);
ALTER TABLE MonHoc
DROP COLUMN description;

