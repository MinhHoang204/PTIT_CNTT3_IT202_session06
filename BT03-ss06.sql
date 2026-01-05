INSERT INTO Student (student_id, full_name, date_of_birth, email)
VALUES (4, 'Vũ Thị Mai', '2002-12-15', 'mai.vu@gmail.com');

-- Kiểm tra sinh viên vừa thêm
SELECT * 
FROM Student
WHERE student_id = 4;

INSERT INTO Enrollment (student_id, subject_id, enroll_date)
VALUES
(4, 1, '2024-09-05'),
(4, 2, '2024-09-05');

-- Kiểm tra lượt đăng ký của sinh viên mới
SELECT *
FROM Enrollment
WHERE student_id = 4;

INSERT INTO Score (student_id, subject_id, mid_score, final_score)
VALUES
(4, 1, 7.0, 8.0),
(4, 2, 6.5, 7.5);

-- Kiểm tra bảng điểm của sinh viên
SELECT *
FROM Score
WHERE student_id = 4;

UPDATE Score
SET final_score = 8.5
WHERE student_id = 4
  AND subject_id = 2;

-- Kiểm tra lại sau khi cập nhật
SELECT *
FROM Score
WHERE student_id = 4;

DELETE FROM Enrollment
WHERE student_id = 4
  AND subject_id = 2;

-- Kiểm tra lại lượt đăng ký
SELECT *
FROM Enrollment
WHERE student_id = 4;

SELECT
    s.student_id,
    s.full_name,
    sub.subject_name,
    sc.mid_score,
    sc.final_score
FROM Student s
JOIN Score sc ON s.student_id = sc.student_id
JOIN Subject sub ON sc.subject_id = sub.subject_id
ORDER BY s.student_id, sub.subject_name;