-- Создание базы данных
CREATE DATABASE univer;
GO
--drop database univer;

-- Таблица Пользователь
CREATE TABLE [User] (
    Id INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    MiddleName NVARCHAR(50) NOT NULL,
    Password NVARCHAR(255) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Phone NVARCHAR(15) NOT NULL,
    Role NVARCHAR(20) NOT NULL CHECK (Role IN ('admin', 'teacher', 'student'))
);
GO

-- Таблица Студент
CREATE TABLE Student (
    Id INT PRIMARY KEY IDENTITY(1,1),
    UserId INT,
    StudentNumber NVARCHAR(50) NOT NULL,
    EnrollmentDate DATE NOT NULL,
    GraduationDate DATE NOT NULL,
    GroupId INT,
    FOREIGN KEY (UserId) REFERENCES [User](Id),
    FOREIGN KEY (GroupId) REFERENCES [Group](Id)
);
GO

-- Таблица Преподаватель
CREATE TABLE Teacher (
    Id INT PRIMARY KEY IDENTITY(1,1),
    UserId INT,
    Position NVARCHAR(50) NOT NULL,
    PulpitId INT,
    FOREIGN KEY (UserId) REFERENCES [User](Id),
    FOREIGN KEY (PulpitId) REFERENCES Pulpit(Id)
);
GO

-- Таблица Группа
CREATE TABLE [Group] (
    Id INT PRIMARY KEY IDENTITY(1,1),
    GroupNumber NVARCHAR(20) NOT NULL,
    Specialty NVARCHAR(100) NOT NULL,
    FacultyId INT,
    FOREIGN KEY (FacultyId) REFERENCES Faculty(Id)
);
GO
ALTER TABLE [Group]
ADD Course INT NOT NULL;

-- Таблица Факультет
CREATE TABLE Faculty (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL
);
GO

-- Таблица Пульпит (Кафедра)
CREATE TABLE Pulpit (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    FacultyId INT,
    FOREIGN KEY (FacultyId) REFERENCES Faculty(Id)
);
GO

-- Таблица Предмет
CREATE TABLE Subject (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    PulpitId INT,
    FOREIGN KEY (PulpitId) REFERENCES Pulpit(Id)
);
GO

-- Таблица Расписание
CREATE TABLE Schedule (
    Id INT PRIMARY KEY IDENTITY(1,1),
    SubjectId INT,
    GroupId INT,
    Time TIME NOT NULL,
    Date DATE NOT NULL,
    Auditorium NVARCHAR(50) NOT NULL,
    FOREIGN KEY (SubjectId) REFERENCES Subject(Id),
    FOREIGN KEY (GroupId) REFERENCES [Group](Id)
);
GO

-- Таблица Преподаватель_Расписание
CREATE TABLE Schedule_Teacher (
    Id INT PRIMARY KEY IDENTITY(1,1),
    ScheduleId INT,
    TeacherId INT,
    FOREIGN KEY (ScheduleId) REFERENCES Schedule(Id),
    FOREIGN KEY (TeacherId) REFERENCES Teacher(Id)
);
GO

-- Таблица Преподаватель_Предмет
CREATE TABLE Teacher_Subject (
    Id INT PRIMARY KEY IDENTITY(1,1),
    TeacherId INT,
    SubjectId INT,
    PulpitId INT,
    FOREIGN KEY (TeacherId) REFERENCES Teacher(Id),
    FOREIGN KEY (SubjectId) REFERENCES Subject(Id),
    FOREIGN KEY (PulpitId) REFERENCES Pulpit(Id)
);
GO

-- Таблица Группа_Предмет
CREATE TABLE Group_Subject (
    Id INT PRIMARY KEY IDENTITY(1,1),
    GroupId INT,
    SubjectId INT,
    FOREIGN KEY (GroupId) REFERENCES [Group](Id),
    FOREIGN KEY (SubjectId) REFERENCES Subject(Id)
);
GO

-- Таблица Аттестация
CREATE TABLE Attestation (
    Id INT PRIMARY KEY IDENTITY(1,1),
    StudentId INT,
    SubjectId INT,
    Grade INT CHECK (Grade >= 0 AND Grade <= 10),
    AttestationDate DATE NOT NULL, 
    FOREIGN KEY (StudentId) REFERENCES Student(Id),
    FOREIGN KEY (SubjectId) REFERENCES Subject(Id)
);
GO

drop table Attestation

select * from [User];
------------------ИНДЕКСЫ-----------------

CREATE INDEX IDX_User_Email ON [User](Email);
GO

CREATE INDEX IDX_Student_Number ON Student(StudentNumber);
GO

CREATE INDEX IDX_User_FullName ON [User](LastName, FirstName, MiddleName);
GO

------------------ПРЕДСТАВЛЕНИЯ-------------------
CREATE VIEW StudentDetails AS
SELECT 
    s.Id AS StudentId,
    u.FirstName,
    u.LastName,
    u.MiddleName,
    s.StudentNumber,
    s.EnrollmentDate,
    s.GraduationDate,
    g.GroupNumber,
    f.Name AS FacultyName
FROM 
    Student s
JOIN 
    [User] u ON s.UserId = u.Id
JOIN 
    [Group] g ON s.GroupId = g.Id
JOIN 
    Faculty f ON g.FacultyId = f.Id;
GO

-------------------------------------------------------
CREATE VIEW TeacherDetails AS
SELECT 
    t.Id AS TeacherId,
    u.FirstName,
    u.LastName,
    u.MiddleName,
    t.Position,
    p.Name AS PulpitName
FROM 
    Teacher t
JOIN 
    [User] u ON t.UserId = u.Id
JOIN 
    Pulpit p ON t.PulpitId = p.Id;
GO
------------------------------------------------------
CREATE VIEW StudentAttestation AS
SELECT 
    a.Id AS AttestationId,
    s.Id AS StudentId,
    CONCAT(u.LastName, ' ', u.FirstName, ' ', u.MiddleName) AS FullName,
    sub.Name AS SubjectName,
    a.Grade,
    a.StudentId AS AttestedStudentId 
FROM 
    Attestation a
JOIN 
    Student s ON a.StudentId = s.Id
JOIN 
    [User] u ON s.UserId = u.Id
JOIN 
    Subject sub ON a.SubjectId = sub.Id;
GO

------------------------------------------
CREATE VIEW ScheduleDetails AS
SELECT 
    sch.Id AS ScheduleId,
    sub.Name AS SubjectName,
    CONCAT(tu.LastName, ' ', tu.FirstName, ' ', tu.MiddleName) AS TeacherFullName,
    sch.Time,
    sch.Date,
    sch.Auditorium,
    g.GroupNumber,
	g.Id AS GroupId
FROM 
    Schedule sch
JOIN 
    Subject sub ON sch.SubjectId = sub.Id
JOIN 
    Schedule_Teacher st ON sch.Id = st.ScheduleId
JOIN 
    Teacher t ON st.TeacherId = t.Id
JOIN 
    [Group] g ON sch.GroupId = g.Id
JOIN 
    [User] tu ON t.UserId = tu.Id;
GO

--------------------- ПРОЦЕДУРЫ ------------------
CREATE PROCEDURE AddStudent
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50),
    @MiddleName NVARCHAR(50),
    @Password NVARCHAR(255),
    @Email NVARCHAR(100),
    @Phone NVARCHAR(15),
    @Role NVARCHAR(20),
    @StudentNumber NVARCHAR(50),
    @EnrollmentDate DATE,
    @GraduationDate DATE,
    @GroupId INT
AS
BEGIN
    DECLARE @UserId INT;

    INSERT INTO [User] (FirstName, LastName, MiddleName, Password, Email, Phone, Role)
    VALUES (@FirstName, @LastName, @MiddleName, @Password, @Email, @Phone, @Role);

    SET @UserId = SCOPE_IDENTITY();

    INSERT INTO Student (UserId, StudentNumber, EnrollmentDate, GraduationDate, GroupId)
    VALUES (@UserId, @StudentNumber, @EnrollmentDate, @GraduationDate, @GroupId);
END;
GO

EXEC AddStudent
    @FirstName = 'Иван',
    @LastName = 'Иванов',
    @MiddleName = 'Иванович',
    @Password = 'securepassword123',
    @Email = 'ivanN@example.com',
    @Phone = '375296163636',
    @Role = 'Student',
    @StudentNumber = '55123456',
    @EnrollmentDate = '2022-09-01',
    @GraduationDate = '2026-06-30',
    @GroupId = 1;

GO
---------------------------------------------
CREATE PROCEDURE AddTeacher
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50),
    @MiddleName NVARCHAR(50),
    @Password NVARCHAR(255),
    @Email NVARCHAR(100),
    @Phone NVARCHAR(15),
    @Role NVARCHAR(20),
    @Position NVARCHAR(50),
    @PulpitId INT
AS
BEGIN
    DECLARE @UserId INT;

    INSERT INTO [User] (FirstName, LastName, MiddleName, Password, Email, Phone, Role)
    VALUES (@FirstName, @LastName, @MiddleName, @Password, @Email, @Phone, @Role);

    SET @UserId = SCOPE_IDENTITY();

    INSERT INTO Teacher (UserId, Position, PulpitId)
    VALUES (@UserId, @Position, @PulpitId);
END;
GO

EXEC AddTeacher
    @FirstName = 'Петр',
    @LastName = 'Петров',
    @MiddleName = 'Петрович',
    @Password = 'securepassword123',
    @Email = 'petr@example.com',
    @Phone = '375296163636',
    @Role = 'Teacher',
    @Position = 'Доцент',
    @PulpitId = 1;
GO
------------------------------------------
CREATE PROCEDURE AddGroup
    @GroupNumber NVARCHAR(20),
    @Specialty NVARCHAR(100),
    @FacultyId INT
AS
BEGIN
    INSERT INTO [Group] (GroupNumber, Specialty, FacultyId)
    VALUES (@GroupNumber, @Specialty, @FacultyId);
END;
GO

EXEC AddGroup
    @GroupNumber = 'Группа 1',
    @Specialty = 'Программная инженерия',
    @FacultyId = 1;
-----------------------------------------
CREATE PROCEDURE AddFaculty
    @Name NVARCHAR(100)
AS
BEGIN
    INSERT INTO Faculty (Name)
    VALUES (@Name);
END;
GO

EXEC AddFaculty
    @Name = 'Факультет информационных технологий';
-----------------------------------------
CREATE PROCEDURE AddSubject
    @Name NVARCHAR(100),
    @PulpitId INT
AS
BEGIN
    INSERT INTO Subject (Name, PulpitId)
    VALUES (@Name, @PulpitId);
END;
GO

EXEC AddSubject
    @Name = 'Программирование',
    @PulpitId = 1;
-----------------------------------------
CREATE PROCEDURE AddPulpit
    @Name NVARCHAR(100),
    @FacultyId INT
AS
BEGIN
    INSERT INTO Pulpit (Name, FacultyId)
    VALUES (@Name, @FacultyId);
END;
GO

EXEC AddPulpit
    @Name = 'Кафедра программирования',
    @FacultyId = 1;
-----------------------------------------
CREATE PROCEDURE AddSchedule
    @SubjectId INT,
    @GroupId INT,
    @Time TIME,
    @Date DATE,
    @Auditorium NVARCHAR(50)
AS
BEGIN
    IF @Date < CAST(GETDATE() AS DATE)
    BEGIN
        RAISERROR('Дата не может быть в прошлом.', 16, 1);
        RETURN;
    END

    INSERT INTO Schedule (SubjectId, GroupId, Time, Date, Auditorium)
    VALUES (@SubjectId, @GroupId, @Time, @Date, @Auditorium);
END;
GO

EXEC AddSchedule
    @SubjectId = 1,
    @GroupId = 1,
    @Time = '10:00:00',
    @Date = '2025-10-01',
    @Auditorium = '101';

--------------------------------------------------
CREATE PROCEDURE AddAttestation
    @StudentId INT,
    @SubjectId INT,
    @Grade INT
AS
BEGIN
    IF @Grade < 0 OR @Grade > 10
    BEGIN
        RAISERROR('Оценка должна быть в пределах от 0 до 10.', 16, 1);
        RETURN;
    END

    INSERT INTO Attestation (StudentId, SubjectId, Grade)
    VALUES (@StudentId, @SubjectId, @Grade);
END;
GO

EXEC AddAttestation
    @StudentId = 3,
    @SubjectId = 1,
    @Grade = 8;

SELECT * from student;
select * from subject;
-------------------------- ФУНКЦИИ ------------------------------
CREATE FUNCTION GetStudentDetails(@StudentId INT)
RETURNS TABLE
AS
RETURN (
    SELECT *
    FROM StudentDetails
    WHERE StudentId = @StudentId
);
GO
-----------------------------------------------------
CREATE FUNCTION GetTeacherDetails(@TeacherId INT)
RETURNS TABLE
AS
RETURN (
    SELECT *
    FROM TeacherDetails
    WHERE TeacherId = @TeacherId
);
GO
------------------------------------------------
CREATE FUNCTION GetStudentAttestation(@StudentId INT)
RETURNS TABLE
AS
RETURN (
    SELECT *
    FROM StudentAttestation
    WHERE StudentId = @StudentId
);
GO
---------------------------------------------------
CREATE FUNCTION GetScheduleForGroup(@GroupId INT)
RETURNS TABLE
AS
RETURN (
    SELECT *
    FROM ScheduleDetails
    WHERE GroupId = @GroupId
);
GO

DECLARE @Id INT = 3; 
BEGIN
    SELECT * FROM GetStudentDetails(@Id);
END;
--select * from Student
--select * from Attestation;


DECLARE @TeacherId INT = 1; 
BEGIN
    SELECT * FROM GetTeacherDetails(@TeacherId);
END;

DECLARE @Id INT = 3;
BEGIN
    SELECT * FROM GetStudentAttestation(@Id);
END;

select * from [Group];
DECLARE @GroupId INT = 1;   
BEGIN
    SELECT * FROM GetScheduleForGroup(@GroupId);
END;