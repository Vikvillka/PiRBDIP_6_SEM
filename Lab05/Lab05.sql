DELETE FROM Schedule_Teacher;
DELETE FROM Teacher_Subject;
DELETE FROM Group_Subject;
DELETE FROM Attestation;
DELETE FROM Schedule;
DELETE FROM Faculty;
DELETE FROM Subject;
DELETE FROM Pulpit;
DELETE FROM [Group];
DELETE FROM Teacher;
DELETE FROM Student;
DELETE FROM [User];

DBCC CHECKIDENT ('[User]', RESEED, 0);
DBCC CHECKIDENT ('Student', RESEED, 0);
DBCC CHECKIDENT ('Teacher', RESEED, 0);
DBCC CHECKIDENT ('[Group]', RESEED, 0);
DBCC CHECKIDENT ('Faculty', RESEED, 0);
DBCC CHECKIDENT ('Pulpit', RESEED, 0);
DBCC CHECKIDENT ('Subject', RESEED, 0);
DBCC CHECKIDENT ('Schedule', RESEED, 0);
DBCC CHECKIDENT ('Schedule_Teacher', RESEED, 0);
DBCC CHECKIDENT ('Teacher_Subject', RESEED, 0);
DBCC CHECKIDENT ('Group_Subject', RESEED, 0);
DBCC CHECKIDENT ('Attestation', RESEED, 0);

INSERT INTO Faculty (Name) VALUES ('Факультет информационных технологий');

INSERT INTO Pulpit (Name, FacultyId) VALUES ('Программная инженирия', 1);
INSERT INTO Pulpit (Name, FacultyId) VALUES ('Информационные системы и технологии', 1);
INSERT INTO Pulpit (Name, FacultyId) VALUES ('Дизайн', 1);

INSERT INTO Subject (Name, PulpitId) VALUES ('Программирование web-приложений', 1);
INSERT INTO Subject (Name, PulpitId) VALUES ('Математический анализ', 3);
INSERT INTO Subject (Name, PulpitId) VALUES ('Информационная безопасность', 2);
INSERT INTO Subject (Name, PulpitId) VALUES ('Системное программирование', 2);
INSERT INTO Subject (Name, PulpitId) VALUES ('Проектирование интернет-серверов', 1);
INSERT INTO Subject (Name, PulpitId) VALUES ('Проектирование и разработка баз данных интернет-приложений', 2);

select * from [group]

INSERT INTO [Group] (GroupNumber, Specialty, FacultyId, Course) 
VALUES 
    ('5', 'ПОИТ', 1, 3),
    ('4', 'ПОИТ', 1, 3),
    ('1', 'ИСИТ', 1, 3),
    ('3', 'ИСИТ', 1, 3),
    ('9', 'ДЕиВИ', 1, 3);

INSERT INTO [User] (FirstName, LastName, MiddleName, Password, Email, Phone, Role) 
VALUES 
    ('Александр', 'Смирнов', 'Александрович', 'password1', 'alexander@example.com', '1112233445', 'student'),
    ('Елена', 'Кузнецова', 'Станиславовна', 'password2', 'elena@example.com', '2223344556', 'student'),
    ('Дмитрий', 'Попов', 'Иванович', 'password3', 'dmitry@example.com', '3334455667', 'student'),
    ('Наталья', 'Соколова', 'Петровна', 'password4', 'natalia@example.com', '4445566778', 'student'),
    ('Игорь', 'Лебедев', 'Александрович', 'password5', 'igor@example.com', '5556677889', 'student'),
    ('Мария', 'Иванова', 'Сергеевна', 'password6', 'maria@example.com', '6667788990', 'student'),
    ('Сергей', 'Федоров', 'Иванович', 'password7', 'sergey@example.com', '7778899001', 'student'),
    ('Ольга', 'Васильева', 'Алексеевна', 'password8', 'olga@example.com', '8889900112', 'student'),
    ('Константин', 'Морозов', 'Станиславович', 'password9', 'constantin@example.com', '9990011223', 'student'),
    ('Татьяна', 'Семенова', 'Дмитриевна', 'password10', 'tatiana@example.com', '0001122334', 'student');

INSERT INTO Student (UserId, StudentNumber, EnrollmentDate, GraduationDate, GroupId) 
VALUES 
    (1, 'S1001', '2022-09-01', '2026-06-30', 1),  
    (2, 'S1002', '2022-09-01', '2026-06-30', 1),  
    (3, 'S1003', '2022-09-01', '2026-06-30', 2),  
    (4, 'S1004', '2022-09-01', '2026-06-30', 2),  
    (5, 'S1005', '2022-09-01', '2026-06-30', 3),  
    (6, 'S1006', '2022-09-01', '2026-06-30', 3),  
    (7, 'S1007', '2022-09-01', '2026-06-30', 4),  
    (8, 'S1008', '2022-09-01', '2026-06-30', 4),  
    (9, 'S1009', '2022-09-01', '2026-06-30', 5),  
    (10, 'S1010', '2022-09-01', '2026-06-30', 5); 


INSERT INTO Attestation (StudentId, SubjectId, Grade, AttestationDate) 
VALUES 
    (1, 1, 9, '2025-01-15'),
    (1, 3, 7, '2025-01-25'),
    (1, 4, 6, '2024-06-15'),
    (2, 1, 10, '2025-01-16'),
    (2, 5, 9, '2025-01-21'),
    (2, 3, 8, '2025-01-26'),
    (2, 4, 7, '2024-06-16'),
    (3, 1, 6, '2025-01-17'),
    (3, 5, 7, '2025-01-22'),
    (3, 3, 10, '2025-01-27'),
    (3, 4, 5, '2024-06-17'),
    (4, 1, 7, '2025-01-18'),
    (4, 5, 8, '2025-01-23'),
    (4, 3, 9, '2025-01-28'),
    (4, 4, 6, '2024-06-18'),
    (5, 1, 5, '2025-01-19'),
    (5, 3, 8, '2025-01-29'),
    (5, 6, 7, '2024-06-19'),
    (6, 1, 9, '2025-01-15'),
    (6, 5, 8, '2025-01-20'),
    (6, 3, 7, '2025-01-25'),
    (6, 6, 6, '2024-06-15'),
    (7, 1, 10, '2025-01-16'),
    (7, 5, 9, '2025-01-21'),
    (7, 3, 8, '2025-01-26'),
    (7, 6, 7, '2024-06-16'),
    (8, 1, 6, '2025-01-17'),
    (8, 5, 7, '2025-01-22'),
    (8, 3, 10, '2025-01-27'),
    (8, 6, 5, '2024-06-17'),
    (9, 2, 5, '2025-01-23'),
    (9, 3, 9, '2025-01-28'),
    (9, 6, 6, '2024-06-18'),
    (10, 2, 8, '2025-01-24'),
    (10, 3, 9, '2025-01-29'),
    (10, 6, 10, '2024-06-19');

delete from Attestation where id = 2;
delete from Attestation where id = 18;

INSERT INTO Attestation (StudentId, SubjectId, Grade, AttestationDate) 
VALUES 
    (5, 5, 2, '2025-01-24'),  
    (1, 5, 1, '2025-01-20');  


INSERT INTO Attestation (StudentId, SubjectId, Grade, AttestationDate) 
VALUES 
    (5, 5, 3, '2025-01-28'); 

INSERT INTO Attestation (StudentId, SubjectId, Grade, AttestationDate) 
VALUES 
    (5, 5, 5, '2025-02-12'),  
    (1, 5, 5, '2025-02-20');  


SELECT * FROM [User];
SELECT * FROM Student;
SELECT * FROM Teacher;
SELECT * FROM [Group];
SELECT * FROM Faculty;
SELECT * FROM Pulpit;
SELECT * FROM Subject;
SELECT * FROM Schedule;
SELECT * FROM Schedule_Teacher;
SELECT * FROM Teacher_Subject;
SELECT * FROM Group_Subject;
SELECT * FROM Attestation;



---------------------- лаб 5 ----------------------------
---Вычисление средней успеваемости студентов помесячно, за квартал, за полгода, за год.

SELECT DISTINCT 
    YEAR(AttestationDate) AS Year,
    MONTH(AttestationDate) AS Month,
    (MONTH(AttestationDate) - 1) / 3 + 1 AS Quarter,  
    CASE 
        WHEN MONTH(AttestationDate) IN (1, 2, 3, 4, 5, 6) THEN '1-я половина'
        ELSE '2-я половина'
    END AS HalfYear,
    AVG(Grade) OVER (PARTITION BY YEAR(AttestationDate), MONTH(AttestationDate)) AS AverageGradeMonthly,
    AVG(Grade) OVER (PARTITION BY YEAR(AttestationDate), (MONTH(AttestationDate) - 1) / 3 + 1) AS AverageGradeQuarterly,
    AVG(Grade) OVER (PARTITION BY YEAR(AttestationDate), 
                     CASE 
                         WHEN MONTH(AttestationDate) IN (1, 2, 3, 4, 5, 6) THEN '1-я половина'
                         ELSE '2-я половина'
                     END) AS AverageGradeHalfYearly,
    AVG(Grade) OVER (PARTITION BY YEAR(AttestationDate)) AS AverageGradeYearly
FROM 
    Attestation
ORDER BY 
    Year, Month;


SELECT 
    YEAR(AttestationDate) AS Год,
    CASE
        WHEN MONTH(AttestationDate) BETWEEN 1 AND 12 THEN MONTH(AttestationDate)
        ELSE NULL
    END AS Месяц,
    'Год' AS Период,
    CASE
        WHEN MONTH(AttestationDate) BETWEEN 1 AND 3 THEN '1-й квартал'
        WHEN MONTH(AttestationDate) BETWEEN 4 AND 6 THEN '2-й квартал'
        WHEN MONTH(AttestationDate) BETWEEN 7 AND 9 THEN '3-й квартал'
        WHEN MONTH(AttestationDate) BETWEEN 10 AND 12 THEN '4-й квартал'
        ELSE NULL
    END AS Квартал,
    CASE
        WHEN MONTH(AttestationDate) BETWEEN 1 AND 6 THEN '1-я половина'
        WHEN MONTH(AttestationDate) BETWEEN 7 AND 12 THEN '2-я половина'
        ELSE NULL
    END AS Половина_года,
    --AVG(Grade) AS Средний_балл
	CAST(AVG(Grade) AS FLOAT) AS Средний_балл
FROM Attestation
WHERE YEAR(AttestationDate) IS NOT NULL
GROUP BY 
    GROUPING SETS (
        (YEAR(AttestationDate), 
        MONTH(AttestationDate),
        CASE
            WHEN MONTH(AttestationDate) BETWEEN 1 AND 3 THEN '1-й квартал'
            WHEN MONTH(AttestationDate) BETWEEN 4 AND 6 THEN '2-й квартал'
            WHEN MONTH(AttestationDate) BETWEEN 7 AND 9 THEN '3-й квартал'
            WHEN MONTH(AttestationDate) BETWEEN 10 AND 12 THEN '4-й квартал'
            ELSE NULL
        END,
        CASE
            WHEN MONTH(AttestationDate) BETWEEN 1 AND 6 THEN '1-я половина'
            WHEN MONTH(AttestationDate) BETWEEN 7 AND 12 THEN '2-я половина'
            ELSE NULL
        END)
    )
HAVING COUNT(*) > 0
ORDER BY Год, Месяц, Период, Квартал;


-- Вычисление средней успеваемости студентов за определенный период:
--•	средний балл;
--•	сравнение среднего балла со средним баллом по факультету (в %);
--•	сравнение среднего балла с наилучшим баллом (в %).
---- CTE (Common Table Expressions)

DECLARE @StartDate DATETIME = '2025-01-01T00:00:00';  
DECLARE @EndDate DATETIME = '2025-02-28T23:59:59';

WITH StudentGrades AS (
    SELECT 
        A.StudentId,
        A.Grade,
        G.FacultyId,
        AVG(A.Grade) OVER (PARTITION BY G.FacultyId) AS AvgFacultyGrade,
        MAX(A.Grade) OVER (PARTITION BY G.FacultyId) AS MaxGrade
    FROM Attestation A
    JOIN Student S ON A.StudentId = S.Id
    JOIN [Group] G ON S.GroupId = G.Id
    WHERE A.AttestationDate BETWEEN @StartDate AND @EndDate
)

SELECT 
    S.Id AS StudentId,
    AVG(G.Grade) AS Средний_балл,
    CONCAT(
        CAST((AVG(G.Grade) * 100.0) / G.AvgFacultyGrade AS DECIMAL(5, 2)),
        '%'
    ) AS Процент_от_среднего_балла_по_факультету,
    CONCAT(
        CAST((AVG(G.Grade) * 100.0) / G.MaxGrade AS DECIMAL(5, 2)),
        '%'
    ) AS Процент_от_наилучшего_балла
FROM StudentGrades G
JOIN Student S ON G.StudentId = S.Id
GROUP BY S.Id, G.AvgFacultyGrade, G.MaxGrade
ORDER BY S.Id;


---5.	Продемонстрируйте применение функции ранжирования ROW_NUMBER() для разбиения результатов запроса на страницы (по 20 строк на каждую страницу).

DECLARE @PageNumber INT = 1;  
DECLARE @PageSize INT = 20;   

WITH RankedAttestation AS (
    SELECT 
        A.*,
        ROW_NUMBER() OVER (ORDER BY A.AttestationDate DESC, A.Id) AS RowNum
    FROM Attestation A
)
SELECT * 
FROM RankedAttestation
WHERE RowNum BETWEEN (@PageNumber - 1) * @PageSize + 1 AND @PageNumber * @PageSize;

SELECT * FROM Attestation;
-- 6.	Продемонстрируйте применение функции ранжирования ROW_NUMBER() для удаления дубликатов.
WITH Duplicates AS (
    SELECT 
        Id,
        ROW_NUMBER() OVER (PARTITION BY StudentId, SubjectId, AttestationDate, Grade ORDER BY Id) AS RowNum
    FROM Attestation
)
SELECT * FROM Duplicates WHERE RowNum > 1;

-- для удаления дубликатов

WITH Duplicates AS (
    SELECT 
        Id,
        ROW_NUMBER() OVER (PARTITION BY StudentId, SubjectId, AttestationDate, Grade ORDER BY Id) AS RowNum
    FROM Attestation
)
DELETE FROM Attestation WHERE Id IN (SELECT Id FROM Duplicates WHERE RowNum > 1);


-------7 Вернуть для каждого студента средние баллы по трем предметам, которые изучались последними.
WITH RankedSubjects AS (
    SELECT 
        a.StudentId,
        a.Grade,
        ROW_NUMBER() OVER (PARTITION BY a.StudentId ORDER BY a.AttestationDate DESC) AS RowNum
    FROM Attestation a
)
SELECT 
    u.FirstName + ' ' + u.LastName AS StudentName,
    rs.StudentId,
    AVG(rs.Grade) AS AvgGradeLast3Subjects
FROM RankedSubjects rs
JOIN Student s ON rs.StudentId = s.UserId
JOIN [User] u ON s.UserId = u.Id
WHERE rs.RowNum <= 3
GROUP BY u.FirstName, u.LastName, rs.StudentId;


---8  Найдите при помощи аналитических функций: Какой студент сдавал экзамен наибольшее число раз по определенному предмету? Вернуть для всех предметов.
SELECT 
    fa.SubjectId,
    sub.Name AS SubjectName,
    u.FirstName + ' ' + u.LastName AS StudentName,
    fa.FailedCount
FROM (
    SELECT 
        a.StudentId,
        a.SubjectId,
        COUNT(*) AS FailedCount,
        RANK() OVER (PARTITION BY a.SubjectId ORDER BY COUNT(*) DESC) AS Rank
    FROM Attestation a
    WHERE a.Grade < 4
    GROUP BY a.StudentId, a.SubjectId
) fa
JOIN [User] u ON fa.StudentId = u.Id
JOIN Subject sub ON fa.SubjectId = sub.Id
WHERE fa.Rank = 1
ORDER BY fa.SubjectId;