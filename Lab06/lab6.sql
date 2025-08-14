DELETE FROM Schedule_Teachers;
DELETE FROM Teacher_Subjects;
DELETE FROM Group_Subjects;
DELETE FROM Attestations;
DELETE FROM Schedule;
DELETE FROM Faculties;
DELETE FROM Subjects;
DELETE FROM Pulpits;
DELETE FROM Groups;
DELETE FROM Teachers;
DELETE FROM Students;
DELETE FROM Users;

select * from Users;
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE Attestations CASCADE CONSTRAINTS';
    EXECUTE IMMEDIATE 'DROP TABLE Subjects CASCADE CONSTRAINTS';
    EXECUTE IMMEDIATE 'DROP TABLE Pulpits CASCADE CONSTRAINTS';
    EXECUTE IMMEDIATE 'DROP TABLE Faculties CASCADE CONSTRAINTS';
    EXECUTE IMMEDIATE 'DROP TABLE Groups CASCADE CONSTRAINTS';
    EXECUTE IMMEDIATE 'DROP TABLE Teachers CASCADE CONSTRAINTS';
    EXECUTE IMMEDIATE 'DROP TABLE Students CASCADE CONSTRAINTS';
    EXECUTE IMMEDIATE 'DROP TABLE Users CASCADE CONSTRAINTS';
END;
/

DROP TABLE Attestations CASCADE CONSTRAINTS

-- Вставка данных в таблицу Faculties
INSERT INTO Faculties (Name) VALUES ('Факультет информационных технологий');

select * from Faculties;
-- Вставка данных в таблицу Pulpits
INSERT INTO Pulpits (Name, FacultyId) VALUES ('Программная инженерия', 1);
INSERT INTO Pulpits (Name, FacultyId) VALUES ('Информационные системы и технологии', 1);
INSERT INTO Pulpits (Name, FacultyId) VALUES ('Дизайн', 1);

-- Вставка данных в таблицу Subjects
INSERT INTO Subjects (Name, PulpitId) VALUES ('Программирование web-приложений', 1);
INSERT INTO Subjects (Name, PulpitId) VALUES ('Математический анализ', 3);
INSERT INTO Subjects (Name, PulpitId) VALUES ('Информационная безопасность', 2);
INSERT INTO Subjects (Name, PulpitId) VALUES ('Системное программирование', 2);
INSERT INTO Subjects (Name, PulpitId) VALUES ('Проектирование интернет-серверов', 1);
INSERT INTO Subjects (Name, PulpitId) VALUES ('Проектирование и разработка баз данных интернет-приложений', 2);


INSERT INTO Groups (GroupNumber, Specialty, FacultyId) VALUES ('5', 'ПОИТ', 1);
INSERT INTO Groups (GroupNumber, Specialty, FacultyId) VALUES ('4', 'ПОИТ', 1);
INSERT INTO Groups (GroupNumber, Specialty, FacultyId) VALUES ('1', 'ИСИТ', 1);
INSERT INTO Groups (GroupNumber, Specialty, FacultyId) VALUES ('3', 'ИСИТ', 1);
INSERT INTO Groups (GroupNumber, Specialty, FacultyId) VALUES ('9', 'ДЕиВИ', 1);

select * from Groups;

INSERT INTO Users (FirstName, LastName, MiddleName, PasswordHash, Email, Phone, UserRole) VALUES 
('Александр', 'Смирнов', 'Александрович', 'password1', 'alexander@example.com', '1112233445', 'student');

INSERT INTO Users (FirstName, LastName, MiddleName, PasswordHash, Email, Phone, UserRole) VALUES 
('Елена', 'Кузнецова', 'Станиславовна', 'password2', 'elena@example.com', '2223344556', 'student');

INSERT INTO Users (FirstName, LastName, MiddleName, PasswordHash, Email, Phone, UserRole) VALUES 
('Дмитрий', 'Попов', 'Иванович', 'password3', 'dmitry@example.com', '3334455667', 'student');

INSERT INTO Users (FirstName, LastName, MiddleName, PasswordHash, Email, Phone, UserRole) VALUES 
('Наталья', 'Соколова', 'Петровна', 'password4', 'natalia@example.com', '4445566778', 'student');

INSERT INTO Users (FirstName, LastName, MiddleName, PasswordHash, Email, Phone, UserRole) VALUES 
('Игорь', 'Лебедев', 'Александрович', 'password5', 'igor@example.com', '5556677889', 'student');

INSERT INTO Users (FirstName, LastName, MiddleName, PasswordHash, Email, Phone, UserRole) VALUES 
('Мария', 'Иванова', 'Сергеевна', 'password6', 'maria@example.com', '6667788990', 'student');

INSERT INTO Users (FirstName, LastName, MiddleName, PasswordHash, Email, Phone, UserRole) VALUES 
('Сергей', 'Федоров', 'Иванович', 'password7', 'sergey@example.com', '7778899001', 'student');

INSERT INTO Users (FirstName, LastName, MiddleName, PasswordHash, Email, Phone, UserRole) VALUES 
('Ольга', 'Васильева', 'Алексеевна', 'password8', 'olga@example.com', '8889900112', 'student');

INSERT INTO Users (FirstName, LastName, MiddleName, PasswordHash, Email, Phone, UserRole) VALUES 
('Константин', 'Морозов', 'Станиславович', 'password9', 'constantin@example.com', '9990011223', 'student');

INSERT INTO Users (FirstName, LastName, MiddleName, PasswordHash, Email, Phone, UserRole) VALUES 
('Татьяна', 'Семенова', 'Дмитриевна', 'password10', 'tatiana@example.com', '0001122334', 'student');

select * from users;

INSERT INTO Students (UserId, StudentNumber, EnrollmentDate, GraduationDate, GroupId) VALUES 
(1, 'S1001', TO_DATE('2022-09-01', 'YYYY-MM-DD'), TO_DATE('2026-06-30', 'YYYY-MM-DD'), 1);

INSERT INTO Students (UserId, StudentNumber, EnrollmentDate, GraduationDate, GroupId) VALUES 
(2, 'S1002', TO_DATE('2022-09-01', 'YYYY-MM-DD'), TO_DATE('2026-06-30', 'YYYY-MM-DD'), 1);

INSERT INTO Students (UserId, StudentNumber, EnrollmentDate, GraduationDate, GroupId) VALUES 
(3, 'S1003', TO_DATE('2022-09-01', 'YYYY-MM-DD'), TO_DATE('2026-06-30', 'YYYY-MM-DD'), 2);

INSERT INTO Students (UserId, StudentNumber, EnrollmentDate, GraduationDate, GroupId) VALUES 
(4, 'S1004', TO_DATE('2022-09-01', 'YYYY-MM-DD'), TO_DATE('2026-06-30', 'YYYY-MM-DD'), 2);

INSERT INTO Students (UserId, StudentNumber, EnrollmentDate, GraduationDate, GroupId) VALUES 
(5, 'S1005', TO_DATE('2022-09-01', 'YYYY-MM-DD'), TO_DATE('2026-06-30', 'YYYY-MM-DD'), 3);

INSERT INTO Students (UserId, StudentNumber, EnrollmentDate, GraduationDate, GroupId) VALUES 
(6, 'S1006', TO_DATE('2022-09-01', 'YYYY-MM-DD'), TO_DATE('2026-06-30', 'YYYY-MM-DD'), 3);

INSERT INTO Students (UserId, StudentNumber, EnrollmentDate, GraduationDate, GroupId) VALUES 
(7, 'S1007', TO_DATE('2022-09-01', 'YYYY-MM-DD'), TO_DATE('2026-06-30', 'YYYY-MM-DD'), 4);

INSERT INTO Students (UserId, StudentNumber, EnrollmentDate, GraduationDate, GroupId) VALUES 
(8, 'S1008', TO_DATE('2022-09-01', 'YYYY-MM-DD'), TO_DATE('2026-06-30', 'YYYY-MM-DD'), 4);

INSERT INTO Students (UserId, StudentNumber, EnrollmentDate, GraduationDate, GroupId) VALUES 
(9, 'S1009', TO_DATE('2022-09-01', 'YYYY-MM-DD'), TO_DATE('2026-06-30', 'YYYY-MM-DD'), 5);

INSERT INTO Students (UserId, StudentNumber, EnrollmentDate, GraduationDate, GroupId) VALUES 
(10, 'S1010', TO_DATE('2022-09-01', 'YYYY-MM-DD'), TO_DATE('2026-06-30', 'YYYY-MM-DD'), 5);

select * from students;
DELETE FROM Attestations 
WHERE EXTRACT(YEAR FROM AttestationDate) = 2025;
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (1, 1, 9, TO_DATE('2025-01-15', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (1, 3, 7, TO_DATE('2025-01-25', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (1, 4, 6, TO_DATE('2024-06-15', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (2, 1, 10, TO_DATE('2025-01-16', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (2, 5, 9, TO_DATE('2025-01-21', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (2, 3, 8, TO_DATE('2025-01-26', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (2, 4, 7, TO_DATE('2024-06-16', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (3, 1, 6, TO_DATE('2025-01-17', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (3, 5, 7, TO_DATE('2025-01-22', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (3, 3, 10, TO_DATE('2025-01-27', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (3, 4, 5, TO_DATE('2024-06-17', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (4, 1, 7, TO_DATE('2025-01-18', 'YYYY-MM-DD'));
INSERT INTO Attestations(StudentId, SubjectId, Grade, AttestationDate) VALUES (4, 5, 8, TO_DATE('2025-01-23', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (4, 3, 9, TO_DATE('2025-01-28', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (4, 4, 6, TO_DATE('2024-06-18', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (5, 1, 5, TO_DATE('2025-01-19', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (5, 3, 8, TO_DATE('2025-01-29', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (5, 6, 7, TO_DATE('2024-06-19', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (6, 1, 9, TO_DATE('2025-01-15', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (6, 5, 8, TO_DATE('2025-01-20', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (6, 3, 7, TO_DATE('2025-01-25', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (6, 6, 6, TO_DATE('2024-06-15', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (7, 1, 10, TO_DATE('2025-01-16', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (7, 5, 9, TO_DATE('2025-01-21', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (7, 3, 8, TO_DATE('2025-01-26', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (7, 6, 7, TO_DATE('2024-06-16', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (8, 1, 6, TO_DATE('2025-01-17', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (8, 5, 7, TO_DATE('2025-01-22', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (8, 3, 10, TO_DATE('2025-01-27', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (8, 6, 5, TO_DATE('2024-06-17', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (9, 2, 5, TO_DATE('2025-01-23', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (9, 3, 9, TO_DATE('2025-01-28', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (9, 6, 6, TO_DATE('2024-06-18', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (10, 2, 8, TO_DATE('2025-01-24', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (10, 3, 9, TO_DATE('2025-01-29', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (10, 6, 10, TO_DATE('2024-06-19', 'YYYY-MM-DD'));


-- Вставка аттестаций для группы 1
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (1, 1, 8, TO_DATE('2024-01-15', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (1, 1, 7, TO_DATE('2024-02-15', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (1, 1, 9, TO_DATE('2024-03-15', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (1, 1, 6, TO_DATE('2024-04-15', 'YYYY-MM-DD'));

-- Вставка аттестаций для группы 2
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (2, 2, 10, TO_DATE('2024-01-16', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (2, 2, 9, TO_DATE('2024-02-16', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (2, 2, 10, TO_DATE('2024-03-16', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (2, 2, 8, TO_DATE('2024-04-16', 'YYYY-MM-DD'));

-- Вставка аттестаций для группы 3
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (3, 3, 5, TO_DATE('2024-01-17', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (3, 3, 6, TO_DATE('2024-02-17', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (3, 3, 7, TO_DATE('2024-03-17', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (3, 3, 4, TO_DATE('2024-04-17', 'YYYY-MM-DD'));

-- Вставка аттестаций для группы 4
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (4, 4, 6, TO_DATE('2024-01-18', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (4, 4, 5, TO_DATE('2024-02-18', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (4, 4, 7, TO_DATE('2024-03-18', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (4, 4, 6, TO_DATE('2024-04-18', 'YYYY-MM-DD'));

-- Вставка аттестаций для группы 5
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (5, 1, 5, TO_DATE('2024-01-19', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (5, 1, 6, TO_DATE('2024-02-19', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (5, 1, 7, TO_DATE('2024-03-19', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (5, 1, 4, TO_DATE('2024-04-19', 'YYYY-MM-DD'));

-- Вставка аттестаций для группы 6
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (6, 2, 9, TO_DATE('2024-01-20', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (6, 2, 8, TO_DATE('2024-02-20', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (6, 2, 10, TO_DATE('2024-03-20', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (6, 2, 7, TO_DATE('2024-04-20', 'YYYY-MM-DD'));

-- Вставка аттестаций для группы 7
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (7, 3, 6, TO_DATE('2024-01-21', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (7, 3, 7, TO_DATE('2024-02-21', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (7, 3, 5, TO_DATE('2024-03-21', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (7, 3, 6, TO_DATE('2024-04-21', 'YYYY-MM-DD'));

-- Вставка аттестаций для группы 8
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (8, 4, 8, TO_DATE('2024-01-22', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (8, 4, 7, TO_DATE('2024-02-22', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (8, 4, 9, TO_DATE('2024-03-22', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (8, 4, 5, TO_DATE('2024-04-22', 'YYYY-MM-DD'));

-- Вставка аттестаций для группы 9
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (9, 5, 7, TO_DATE('2024-01-23', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (9, 5, 6, TO_DATE('2024-02-23', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (9, 5, 8, TO_DATE('2024-03-23', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (9, 5, 5, TO_DATE('2024-04-23', 'YYYY-MM-DD'));

select * from attestations;
delete from Attestations where id = 2;
delete from Attestations where id = 18;

INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (5, 5, 2, TO_DATE('2025-01-24', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (1, 5, 1, TO_DATE('2025-01-20', 'YYYY-MM-DD'));

INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (5, 5, 3, TO_DATE('2025-01-28', 'YYYY-MM-DD'));

INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (5, 5, 5, TO_DATE('2025-02-12', 'YYYY-MM-DD'));
INSERT INTO Attestations (StudentId, SubjectId, Grade, AttestationDate) VALUES (1, 5, 5, TO_DATE('2025-02-20', 'YYYY-MM-DD'));




---Вычисление средней успеваемости студентов помесячно, за квартал, за полгода, за год
SELECT DISTINCT 
    EXTRACT(YEAR FROM AttestationDate) AS Year,
    EXTRACT(MONTH FROM AttestationDate) AS Month,
    FLOOR((EXTRACT(MONTH FROM AttestationDate) - 1) / 3) + 1 AS Quarter,  
    CASE 
        WHEN EXTRACT(MONTH FROM AttestationDate) IN (1, 2, 3, 4, 5, 6) THEN '1-я половина'
        ELSE '2-я половина'
    END AS HalfYear,
    ROUND(AVG(Grade) OVER (PARTITION BY EXTRACT(YEAR FROM AttestationDate), EXTRACT(MONTH FROM AttestationDate)), 0) AS AverageGradeMonthly,
    ROUND(AVG(Grade) OVER (PARTITION BY EXTRACT(YEAR FROM AttestationDate), FLOOR((EXTRACT(MONTH FROM AttestationDate) - 1) / 3) + 1), 0) AS AverageGradeQuarterly,
    ROUND(AVG(Grade) OVER (PARTITION BY EXTRACT(YEAR FROM AttestationDate), 
                     CASE 
                         WHEN EXTRACT(MONTH FROM AttestationDate) IN (1, 2, 3, 4, 5, 6) THEN '1-я половина'
                         ELSE '2-я половина'
                     END), 0) AS AverageGradeHalfYearly,
    ROUND(AVG(Grade) OVER (PARTITION BY EXTRACT(YEAR FROM AttestationDate)), 0) AS AverageGradeYearly
FROM 
    Attestations
ORDER BY 
    Year, Month;


-- Вычисление средней успеваемости студентов за определенный период:
--•	средний балл;
--•	сравнение среднего балла со средним баллом по факультету (в %);
--•	сравнение среднего балла с наилучшим баллом (в %).
---- CTE (Common Table Expressions)
WITH StudentGrades AS
  (SELECT A.StudentId,
    A.Grade,
    G.FacultyId,
    AVG(A.Grade) OVER (PARTITION BY G.FacultyId) AS AvgFacultyGrade,
    MAX(A.Grade) OVER (PARTITION BY G.FacultyId) AS MaxGrade
  FROM Attestations A
  JOIN Students S
  ON A.StudentId = S.Id
  JOIN Groups G
  ON S.GroupId = G.Id
  WHERE A.AttestationDate BETWEEN TO_DATE('2025-01-01T00:00:00', 'YYYY-MM-DD"T"HH24:MI:SS') AND TO_DATE('2025-02-28T23:59:59', 'YYYY-MM-DD"T"HH24:MI:SS')
  )
SELECT S.Id                                                                        AS StudentId,
  ROUND(AVG(G.Grade))                                                              AS Средний_балл,
  CONCAT( CAST((AVG(G.Grade) * 100.0) / G.AvgFacultyGrade AS DECIMAL(5, 2)), '%' ) AS Процент_по_фак,
  CONCAT( CAST((AVG(G.Grade) * 100.0) / G.MaxGrade AS        DECIMAL(5, 2)), '%' ) AS Процент_от_балла
FROM StudentGrades G
JOIN Students S
ON G.StudentId = S.Id
GROUP BY S.Id,
  G.AvgFacultyGrade,
  G.MaxGrade
ORDER BY S.Id;


-------7 Вернуть для каждого студента средние баллы по трем предметам, которые изучались последними.
WITH RankedSubjects AS (
    SELECT 
        a.StudentId,
        a.Grade,
        ROW_NUMBER() OVER (PARTITION BY a.StudentId ORDER BY a.AttestationDate DESC) AS RowNumber
    FROM Attestations a
)
SELECT 
    u.FirstName || ' ' || u.LastName AS StudentName,
    rs.StudentId,
    ROUND(AVG(rs.Grade)) AS AvgGradeLast3Subjects
FROM RankedSubjects rs
JOIN Students s ON rs.StudentId = s.Id
JOIN Users u ON s.UserId = u.Id
WHERE rs.RowNumber <= 3
GROUP BY u.FirstName, u.LastName, rs.StudentId;


SELECT 
    g.GroupNumber,
    TRUNC(a.AttestationDate, 'MONTH') AS MonthDate,
    AVG(a.Grade) AS AvgGrade
FROM 
    Attestations a
JOIN 
    Students s ON a.StudentId = s.Id
JOIN 
    Groups g ON s.GroupId = g.Id
WHERE 
    g.GroupNumber = 5
GROUP BY 
    g.GroupNumber, TRUNC(a.AttestationDate, 'MONTH')
ORDER BY 
    MonthDate;

---8  Найдите при помощи аналитических функций: Какой студент сдавал экзамен наибольшее число раз по определенному предмету? Вернуть для всех предметов.

SELECT 
    fa.SubjectId,
    sub.Name AS SubjectName,
    u.FirstName || ' ' || u.LastName AS StudentName,
    fa.FailedCount
FROM (
    SELECT 
        a.StudentId,
        a.SubjectId,
        COUNT(*) AS FailedCount,
        RANK() OVER (PARTITION BY a.SubjectId ORDER BY COUNT(*) DESC) AS Rank
    FROM Attestations a
    WHERE a.Grade < 4
    GROUP BY a.StudentId, a.SubjectId
) fa
JOIN Users u ON fa.StudentId = u.Id
JOIN Subjects sub ON fa.SubjectId = sub.Id
WHERE fa.Rank = 1
ORDER BY fa.SubjectId;




