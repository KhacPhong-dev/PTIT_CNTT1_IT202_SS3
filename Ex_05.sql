CREATE TABLE Score (
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    mid_score DECIMAL(4,2),
    final_score DECIMAL(4,2),

    CONSTRAINT pk_score PRIMARY KEY (student_id, subject_id),

    CONSTRAINT fk_score_student
        FOREIGN KEY (student_id)
        REFERENCES Student(student_id),

    CONSTRAINT fk_score_subject
        FOREIGN KEY (subject_id)
        REFERENCES Subject(subject_id),

    CONSTRAINT ck_mid_score CHECK (mid_score BETWEEN 0 AND 10),
    CONSTRAINT ck_final_score CHECK (final_score BETWEEN 0 AND 10)
);
INSERT INTO Score (student_id, subject_id, mid_score, final_score)
VALUES
(1, 1, 7.5, 8.5),
(1, 2, 6.0, 7.0),
(2, 1, 8.0, 9.0);
UPDATE Score
SET final_score = 8.0
WHERE student_id = 1
  AND subject_id = 2;
SELECT *
FROM Score;
SELECT *
FROM Score
WHERE final_score >= 8;
