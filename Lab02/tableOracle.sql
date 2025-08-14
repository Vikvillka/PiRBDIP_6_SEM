-- Таблица Пользователь
CREATE TABLE Users (
    Id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    FirstName VARCHAR2(50) NOT NULL,
    LastName VARCHAR2(50) NOT NULL,
    MiddleName VARCHAR2(50) NOT NULL,
    PasswordHash VARCHAR2(255) NOT NULL,
    Email VARCHAR2(100) NOT NULL UNIQUE,
    Phone VARCHAR2(15) NOT NULL,
    UserRole VARCHAR2(20) NOT NULL CHECK (UserRole IN ('admin', 'teacher', 'student'))
);

-- Таблица Студент
CREATE TABLE Students (
    Id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    UserId NUMBER,
    StudentNumber VARCHAR2(50) NOT NULL,
    EnrollmentDate DATE NOT NULL,
    GraduationDate DATE NOT NULL,
    GroupId NUMBER,
    CONSTRAINT fk_User FOREIGN KEY (UserId) REFERENCES Users(Id),
    CONSTRAINT fk_Group FOREIGN KEY (GroupId) REFERENCES Groups(Id)
);

-- Таблица Преподаватель
CREATE TABLE Teachers (
    Id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    UserId NUMBER,
    Position VARCHAR2(50) NOT NULL,
    PulpitId NUMBER,
    CONSTRAINT fk_Teachers_User FOREIGN KEY (UserId) REFERENCES Users(Id),
    CONSTRAINT fk_Teachers_Pulpit FOREIGN KEY (PulpitId) REFERENCES Pulpits(Id)
);

-- Таблица Группа
CREATE TABLE Groups (
    Id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    GroupNumber VARCHAR2(20) NOT NULL,
    Specialty VARCHAR2(100) NOT NULL,
    FacultyId NUMBER,
    CONSTRAINT fk_Faculty FOREIGN KEY (FacultyId) REFERENCES Faculties(Id)
);

-- Таблица Факультет
CREATE TABLE Faculties (
    Id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Name VARCHAR2(100) NOT NULL
);

-- Таблица Кафедра
CREATE TABLE Pulpits (
    Id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Name VARCHAR2(100) NOT NULL,
    FacultyId NUMBER,
    CONSTRAINT fk_Faculty_Pulpit FOREIGN KEY (FacultyId) REFERENCES Faculties(Id)
);


-- Таблица Предмет
CREATE TABLE Subjects (
    Id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Name VARCHAR2(100) NOT NULL,
    PulpitId NUMBER,
    CONSTRAINT fk_Pulpit FOREIGN KEY (PulpitId) REFERENCES Pulpits(Id)
);

-- Таблица Расписание
CREATE TABLE Schedule (
    Id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    SubjectId NUMBER,
    GroupId NUMBER,
    LessonTime TIMESTAMP NOT NULL,
    LessonDate DATE NOT NULL,
    Classroom VARCHAR2(50) NOT NULL,
    CONSTRAINT fk_Subject_Schedule FOREIGN KEY (SubjectId) REFERENCES Subjects(Id),
    CONSTRAINT fk_Group_Schedule FOREIGN KEY (GroupId) REFERENCES Groups(Id)
);



-- Таблица Преподаватель_Расписание
CREATE TABLE Schedule_Teachers (
    Id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ScheduleId NUMBER,
    TeacherId NUMBER,
    CONSTRAINT fk_Schedule FOREIGN KEY (ScheduleId) REFERENCES Schedule(Id),
    CONSTRAINT fk_Teacher FOREIGN KEY (TeacherId) REFERENCES Teachers(Id)
);

-- Таблица Преподаватель_Предмет
CREATE TABLE Teacher_Subjects (
    Id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    TeacherId NUMBER,
    SubjectId NUMBER,
    PulpitId NUMBER,
    CONSTRAINT fk_Teacher_Subject FOREIGN KEY (TeacherId) REFERENCES Teachers(Id),
    CONSTRAINT fk_Subject_Subject FOREIGN KEY (SubjectId) REFERENCES Subjects(Id),
    CONSTRAINT fk_Pulpit_Subject FOREIGN KEY (PulpitId) REFERENCES Pulpits(Id)
);

-- Таблица Группа_Предмет
CREATE TABLE Group_Subjects (
    Id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    GroupId NUMBER,
    SubjectId NUMBER,
    CONSTRAINT fk_Group_Subject FOREIGN KEY (GroupId) REFERENCES Groups(Id),
    CONSTRAINT fk_Subject_Group FOREIGN KEY (SubjectId) REFERENCES Subjects(Id)
);

-- Таблица Аттестация
CREATE TABLE Attestations (
    Id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    StudentId NUMBER,
    SubjectId NUMBER,
    AttestationDate DATE,
    Grade NUMBER CHECK (Grade >= 0 AND Grade <= 10),
    CONSTRAINT fk_Student FOREIGN KEY (StudentId) REFERENCES Students(Id),
    CONSTRAINT fk_Subject FOREIGN KEY (SubjectId) REFERENCES Subjects(Id)
);

ALTER TABLE Attestations
ADD AttestationDate DATE;

SELECT table_name 
FROM user_tables 
WHERE table_name IN ('USERS', 'STUDENTS', 'TEACHERS', 'GROUPS', 'FACULTIES', 'PULPITS', 'SUBJECTS', 'SCHEDULE', 
                      'SCHEDULE_TEACHERS', 'TEACHER_SUBJECTS', 'GROUP_SUBJECTS', 'ATTESTATIONS');
                      
--------------------------- ИНДЕКСЫ -----------------
CREATE INDEX IDX_Student_Number ON Students(StudentNumber);

CREATE INDEX IDX_User_FullName ON Users(LastName, FirstName, MiddleName);

----------------------------ПРЕДСТАВЛЕНИЯ---------------
-- Представление с деталями студентов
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
    Students s
JOIN 
    Users u ON s.UserId = u.Id
JOIN 
    Groups g ON s.GroupId = g.Id
JOIN 
    Faculties f ON g.FacultyId = f.Id;

-------------------------------------------------------

-- Представление с деталями преподавателей
CREATE VIEW TeacherDetails AS
SELECT 
    t.Id AS TeacherId,
    u.FirstName,
    u.LastName,
    u.MiddleName,
    t.Position,
    p.Name AS PulpitName
FROM 
    Teachers t
JOIN 
    Users u ON t.UserId = u.Id
JOIN 
    Pulpits p ON t.PulpitId = p.Id;

------------------------------------------------------

-- Представление с аттестацией студентов
CREATE VIEW StudentAttestation AS
SELECT 
    a.Id AS AttestationId,
    s.Id AS StudentId,
    u.LastName || ' ' || u.FirstName || ' ' || u.MiddleName AS FullName,
    sub.Name AS SubjectName,
    a.Grade,
    a.StudentId AS AttestedStudentId 
FROM 
    Attestations a
JOIN 
    Students s ON a.StudentId = s.Id
JOIN 
    Users u ON s.UserId = u.Id
JOIN 
    Subjects sub ON a.SubjectId = sub.Id;

------------------------------------------------------

-- Представление с расписанием
CREATE VIEW ScheduleDetails AS
SELECT 
    sch.Id AS ScheduleId,
    sub.Name AS SubjectName,
    tu.LastName || ' ' || tu.FirstName || ' ' || tu.MiddleName AS TeacherFullName,
    sch.LessonTime,
    sch.LessonDate,
    sch.Classroom,
    g.GroupNumber,
    g.Id AS GroupId
FROM 
    Schedule sch
JOIN 
    Subjects sub ON sch.SubjectId = sub.Id
JOIN 
    Schedule_Teachers st ON sch.Id = st.ScheduleId
JOIN 
    Teachers t ON st.TeacherId = t.Id
JOIN 
    Groups g ON sch.GroupId = g.Id
JOIN 
    Users tu ON t.UserId = tu.Id;

--------------------- ПРОЦЕДУРЫ --------------------
-- Добавление студента
CREATE OR REPLACE PROCEDURE AddStudent(
    p_FirstName VARCHAR2,
    p_LastName VARCHAR2,
    p_MiddleName VARCHAR2,
    p_PasswordHash VARCHAR2,
    p_Email VARCHAR2,
    p_Phone VARCHAR2,
    p_Role VARCHAR2,
    p_StudentNumber VARCHAR2,
    p_EnrollmentDate DATE,
    p_GraduationDate DATE,
    p_GroupId NUMBER
) AS
    v_UserId NUMBER;
BEGIN
    INSERT INTO Users (FirstName, LastName, MiddleName, PasswordHash, Email, Phone, UserRole)
    VALUES (p_FirstName, p_LastName, p_MiddleName, p_PasswordHash, p_Email, p_Phone, p_Role)
    RETURNING Id INTO v_UserId;

    INSERT INTO Students (UserId, StudentNumber, EnrollmentDate, GraduationDate, GroupId)
    VALUES (v_UserId, p_StudentNumber, p_EnrollmentDate, p_GraduationDate, p_GroupId);
END;
/
------------------------------------------------------------

-- Добавление преподавателя
CREATE OR REPLACE PROCEDURE AddTeacher(
    p_FirstName VARCHAR2,
    p_LastName VARCHAR2,
    p_MiddleName VARCHAR2,
    p_PasswordHash VARCHAR2,
    p_Email VARCHAR2,
    p_Phone VARCHAR2,
    p_Role VARCHAR2,
    p_Position VARCHAR2,
    p_PulpitId NUMBER
) AS
    v_UserId NUMBER;
BEGIN
    INSERT INTO Users (FirstName, LastName, MiddleName, PasswordHash, Email, Phone, UserRole)
    VALUES (p_FirstName, p_LastName, p_MiddleName, p_PasswordHash, p_Email, p_Phone, p_Role)
    RETURNING Id INTO v_UserId;

    INSERT INTO Teachers (UserId, Position, PulpitId)
    VALUES (v_UserId, p_Position, p_PulpitId);
END;
/
------------------------------------------------------------

-- Добавление группы
CREATE OR REPLACE PROCEDURE AddGroup(
    p_GroupNumber VARCHAR2,
    p_Specialty VARCHAR2,
    p_FacultyId NUMBER
) AS
BEGIN
    INSERT INTO Groups (GroupNumber, Specialty, FacultyId)
    VALUES (p_GroupNumber, p_Specialty, p_FacultyId);
END;
/
------------------------------------------------------------

-- Добавление факультета
CREATE OR REPLACE PROCEDURE AddFaculty(
    p_Name VARCHAR2
) AS
BEGIN
    INSERT INTO Faculties (Name)
    VALUES (p_Name);
END;
/
------------------------------------------------------------

-- Добавление предмета
CREATE OR REPLACE PROCEDURE AddSubject(
    p_Name VARCHAR2,
    p_PulpitId NUMBER
) AS
BEGIN
    INSERT INTO Subjects (Name, PulpitId)
    VALUES (p_Name, p_PulpitId);
END;
/
------------------------------------------------------------

-- Добавление кафедры
CREATE OR REPLACE PROCEDURE AddPulpit(
    p_Name VARCHAR2,
    p_FacultyId NUMBER
) AS
BEGIN
    INSERT INTO Pulpits (Name, FacultyId)
    VALUES (p_Name, p_FacultyId);
END;
/
------------------------------------------------------------

-- Добавление расписания
CREATE OR REPLACE PROCEDURE AddSchedule(
    p_SubjectId NUMBER,
    p_GroupId NUMBER,
    p_LessonTime TIMESTAMP,
    p_LessonDate DATE,
    p_Classroom VARCHAR2
) AS
BEGIN
    IF p_LessonDate < SYSDATE THEN
        RAISE_APPLICATION_ERROR(-20001, 'Дата не может быть в прошлом.');
    END IF;

    INSERT INTO Schedule (SubjectId, GroupId, LessonTime, LessonDate, Classroom)
    VALUES (p_SubjectId, p_GroupId, p_LessonTime, p_LessonDate, p_Classroom);
END;
/
------------------------------------------------------------

-- Добавление аттестации
CREATE OR REPLACE PROCEDURE AddAttestation(
    p_StudentId NUMBER,
    p_SubjectId NUMBER,
    p_Grade NUMBER
) AS
BEGIN
    IF p_Grade < 0 OR p_Grade > 10 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Оценка должна быть в пределах от 0 до 10.');
    END IF;

    INSERT INTO Attestations (StudentId, SubjectId, Grade)
    VALUES (p_StudentId, p_SubjectId, p_Grade);
END;
/



BEGIN
    AddFaculty('Факультет информационных технологий');
END;
/


BEGIN
    AddPulpit('Кафедра программирования', 1); 
END;
/


BEGIN
    AddGroup('ИТ-01', 'Информационные технологии', 1); 
END;
/


BEGIN
    AddTeacher(
        'Иван', 
        'Иванов', 
        'Иванович', 
        'hashed_password', 
        'ivan@example.com', 
        '1234567890', 
        'teacher', 
        'доцент', 
        1 
    );
END;
/

BEGIN
    AddStudent(
        'Сергей', 
        'Сергеев', 
        'Сергеевич', 
        'hashed_password', 
        'sergey@example.com', 
        '0987654321', 
        'student', 
        '202301', 
        TO_DATE('2023-09-01', 'YYYY-MM-DD'), 
        TO_DATE('2027-06-30', 'YYYY-MM-DD'), 
        1 
    );
END;
/

BEGIN
    AddSubject('Программирование', 1);
END;
/

BEGIN
    AddSchedule(
        1,
        1,
        SYSTIMESTAMP, 
        TO_DATE('2025-10-01', 'YYYY-MM-DD'), 
        '101'
    );
END;
/

BEGIN
    AddAttestation(
        1, 
        1, 
        9
    );
END;

/
-----------------------------ФУНКЦИИ-----------------------
CREATE OR REPLACE PACKAGE UniversityPackage AS
    TYPE RefCursor IS REF CURSOR;

    FUNCTION GetStudentDetails(p_StudentId INT) RETURN RefCursor;
    FUNCTION GetTeacherDetails(p_TeacherId INT) RETURN RefCursor;
    FUNCTION GetStudentAttestation(p_StudentId INT) RETURN RefCursor;
    FUNCTION GetScheduleForGroup(p_GroupId INT) RETURN RefCursor;
END UniversityPackage;

CREATE OR REPLACE PACKAGE BODY UniversityPackage AS

    FUNCTION GetStudentDetails(p_StudentId INT) RETURN RefCursor IS
        v_cursor RefCursor;
    BEGIN
        OPEN v_cursor FOR
        SELECT * FROM StudentDetails WHERE StudentId = p_StudentId;
        RETURN v_cursor;
    END GetStudentDetails;

    FUNCTION GetTeacherDetails(p_TeacherId INT) RETURN RefCursor IS
        v_cursor RefCursor;
    BEGIN
        OPEN v_cursor FOR
        SELECT * FROM TeacherDetails WHERE TeacherId = p_TeacherId;
        RETURN v_cursor;
    END GetTeacherDetails;

    FUNCTION GetStudentAttestation(p_StudentId INT) RETURN RefCursor IS
        v_cursor RefCursor;
    BEGIN
        OPEN v_cursor FOR
        SELECT * FROM StudentAttestation WHERE StudentId = p_StudentId;
        RETURN v_cursor;
    END GetStudentAttestation;

    FUNCTION GetScheduleForGroup(p_GroupId INT) RETURN RefCursor IS
        v_cursor RefCursor;
    BEGIN
        OPEN v_cursor FOR
        SELECT * FROM ScheduleDetails WHERE GroupId = p_GroupId;
        RETURN v_cursor;
    END GetScheduleForGroup;

END UniversityPackage;


SET SERVEROUTPUT ON;
DECLARE
    v_cursor UniversityPackage.RefCursor;
    
    v_StudentId INT;
    v_FirstName VARCHAR2(50);
    v_LastName VARCHAR2(50);
    v_MiddleName VARCHAR2(50);
    v_StudentNumber VARCHAR2(20);
    v_EnrollmentDate DATE;
    v_GraduationDate DATE;
    v_GroupNumber VARCHAR2(20);
    v_FacultyName VARCHAR2(100);
    
BEGIN
    v_cursor := UniversityPackage.GetStudentDetails(1); 

    LOOP
        FETCH v_cursor INTO 
            v_StudentId, v_FirstName, v_LastName, v_MiddleName, 
            v_StudentNumber, v_EnrollmentDate, v_GraduationDate, 
            v_GroupNumber, v_FacultyName;
        EXIT WHEN v_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Студент: ' || v_LastName || ' ' || v_FirstName || ' (' || v_StudentNumber || ')');
        DBMS_OUTPUT.PUT_LINE('Группа: ' || v_GroupNumber || ', Факультет: ' || v_FacultyName);
    END LOOP;

    CLOSE v_cursor;
END;
/

SET SERVEROUTPUT ON;
DECLARE
    v_cursor UniversityPackage.RefCursor;
    
    v_TeacherId INT;
    v_FirstName VARCHAR2(50);
    v_LastName VARCHAR2(50);
    v_MiddleName VARCHAR2(50);
    v_Position VARCHAR2(100);
    v_PulpitName VARCHAR2(100);
    
BEGIN
    v_cursor := UniversityPackage.GetTeacherDetails(1); 

    LOOP
        FETCH v_cursor INTO 
            v_TeacherId, v_FirstName, v_LastName, v_MiddleName, 
            v_Position, v_PulpitName;
        EXIT WHEN v_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Преподаватель: ' || v_LastName || ' ' || v_FirstName || ', Должность: ' || v_Position);
        DBMS_OUTPUT.PUT_LINE('Кафедра: ' || v_PulpitName);
    END LOOP;

    CLOSE v_cursor;
END;
/

SET SERVEROUTPUT ON;
DECLARE
    v_cursor UniversityPackage.RefCursor;
    
    v_AttestationId INT;
    v_StudentId INT;
    v_FullName VARCHAR2(150);
    v_SubjectName VARCHAR2(100);
    v_Grade INT;
    v_AttestedStudentId INT;
    
BEGIN
    v_cursor := UniversityPackage.GetStudentAttestation(1); 

    LOOP
        FETCH v_cursor INTO 
            v_AttestationId, v_StudentId, v_FullName, v_SubjectName, 
            v_Grade, v_AttestedStudentId;
        EXIT WHEN v_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Аттестация: ' || v_SubjectName || ' - Оценка: ' || v_Grade);
        DBMS_OUTPUT.PUT_LINE('Студент: ' || v_FullName);
    END LOOP;

    CLOSE v_cursor;
END;
/

