UPDATE Student
SET email = 'an.nguyen_new@example.com'
WHERE email = 'an.nguyen@example.com';
UPDATE Student
SET email = 'cuong.le_new@example.com'
WHERE student_id = 3;
UPDATE Student
SET date_of_birth = '2003-03-15'
WHERE full_name = 'Nguyễn Văn An';
UPDATE Student
SET date_of_birth = '2002-10-10'
WHERE student_id = 2;
DELETE FROM Student
WHERE student_id = 5;
SELECT *
FROM Student;
