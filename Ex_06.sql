INSERT INTO Student (full_name, date_of_birth, email)
VALUES ('Phạm Quốc Huy', '2003-09-15', 'huy.pham@example.com');
INSERT INTO Enrollment (student_id, subject_id, enroll_date)
VALUES
(4, 1, '2025-01-15'),
(4, 2, '2025-01-15');
INSERT INTO Score (student_id, subject_id, mid_score, final_score)
VALUES
(4, 1, 7.0, 8.0),
(4, 2, 6.5, 7.5);
UPDATE Score
SET final_score = 8.5
WHERE student_id = 4
  AND subject_id = 2;
DELETE FROM Enrollment
WHERE student_id = 4
  AND subject_id = 1;
SELECT
    s.student_id,
    s.full_name,
    sub.subject_name,
    sc.mid_score,
    sc.final_score
FROM Student s
JOIN Score sc ON s.student_id = sc.student_id
JOIN Subject sub ON sc.subject_id = sub.subject_id
