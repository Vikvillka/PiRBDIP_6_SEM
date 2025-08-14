-- 1. Удаляем все объекты в правильном порядке
BEGIN
   BEGIN EXECUTE IMMEDIATE 'DROP VIEW Students_Obj_View'; EXCEPTION WHEN OTHERS THEN NULL; END;
   BEGIN EXECUTE IMMEDIATE 'DROP VIEW Groups_Obj_View'; EXCEPTION WHEN OTHERS THEN NULL; END;
   
   BEGIN EXECUTE IMMEDIATE 'DROP TABLE Students_Obj CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
   BEGIN EXECUTE IMMEDIATE 'DROP TABLE Groups_Obj CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
   
   BEGIN EXECUTE IMMEDIATE 'DROP TYPE StudentObj FORCE'; EXCEPTION WHEN OTHERS THEN NULL; END;
   BEGIN EXECUTE IMMEDIATE 'DROP TYPE GroupObj FORCE'; EXCEPTION WHEN OTHERS THEN NULL; END;
END;


-- объектный тип GroupObj
CREATE OR REPLACE TYPE GroupObj AS OBJECT (
    GroupId NUMBER,
    GroupNumber VARCHAR2(10),
    Specialty VARCHAR2(50),
    FacultyId NUMBER,
    
    CONSTRUCTOR FUNCTION GroupObj(p_GroupNumber VARCHAR2, p_Specialty VARCHAR2, p_FacultyId NUMBER)
        RETURN SELF AS RESULT,
    
    MAP MEMBER FUNCTION CompareGroups RETURN NUMBER,
    
    MEMBER FUNCTION GetGroupInfo RETURN VARCHAR2,
    
    MEMBER PROCEDURE PrintGroupInfo
);


-- тело типа GroupObj
CREATE OR REPLACE TYPE BODY GroupObj AS
    CONSTRUCTOR FUNCTION GroupObj(p_GroupNumber VARCHAR2, p_Specialty VARCHAR2, p_FacultyId NUMBER)
        RETURN SELF AS RESULT
    IS
    BEGIN
        SELF.GroupId := NULL;
        SELF.GroupNumber := p_GroupNumber;
        SELF.Specialty := p_Specialty;
        SELF.FacultyId := p_FacultyId;
        RETURN;
    END;
    
    MAP MEMBER FUNCTION CompareGroups RETURN NUMBER IS
    BEGIN
        RETURN TO_NUMBER(GroupNumber) * 1000 + LENGTH(Specialty);
    END;
    
    MEMBER FUNCTION GetGroupInfo RETURN VARCHAR2 IS
    BEGIN
        RETURN 'Группа ' || GroupNumber || ' (' || Specialty || ')';
    END;
    
    MEMBER PROCEDURE PrintGroupInfo IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Информация о группе:');
        DBMS_OUTPUT.PUT_LINE('Номер: ' || GroupNumber);
        DBMS_OUTPUT.PUT_LINE('Специальность: ' || Specialty);
        DBMS_OUTPUT.PUT_LINE('ID факультета: ' || FacultyId);
    END;
END;


-- объектный тип StudentObj
CREATE OR REPLACE TYPE StudentObj AS OBJECT (
    StudentId NUMBER,
    UserId NUMBER,
    StudentNumber VARCHAR2(20),
    EnrollmentDate DATE,
    GraduationDate DATE,
    GroupId NUMBER, 
    
    CONSTRUCTOR FUNCTION StudentObj(p_UserId NUMBER, p_StudentNumber VARCHAR2, 
                                  p_EnrollmentDate DATE, p_GraduationDate DATE, p_GroupId NUMBER)
        RETURN SELF AS RESULT,
    
    ORDER MEMBER FUNCTION CompareStudents(other IN StudentObj) RETURN NUMBER,
    
    MEMBER FUNCTION GetStudyDuration RETURN NUMBER,
    
    MEMBER PROCEDURE PrintStudentInfo
);


-- Тело типа StudentObj
CREATE OR REPLACE TYPE BODY StudentObj AS
    CONSTRUCTOR FUNCTION StudentObj(p_UserId NUMBER, p_StudentNumber VARCHAR2, 
                                  p_EnrollmentDate DATE, p_GraduationDate DATE, p_GroupId NUMBER)
        RETURN SELF AS RESULT
    IS
    BEGIN
        SELF.StudentId := NULL;
        SELF.UserId := p_UserId;
        SELF.StudentNumber := p_StudentNumber;
        SELF.EnrollmentDate := p_EnrollmentDate;
        SELF.GraduationDate := p_GraduationDate;
        SELF.GroupId := p_GroupId;
        RETURN;
    END;
    
    ORDER MEMBER FUNCTION CompareStudents(other IN StudentObj) RETURN NUMBER IS
    BEGIN
        IF SELF.StudentNumber < other.StudentNumber THEN RETURN -1;
        ELSIF SELF.StudentNumber = other.StudentNumber THEN RETURN 0;
        ELSE RETURN 1; END IF;
    END;
    
    MEMBER FUNCTION GetStudyDuration RETURN NUMBER IS
    BEGIN
        RETURN MONTHS_BETWEEN(GraduationDate, EnrollmentDate) / 12;
    END;
    
    MEMBER PROCEDURE PrintStudentInfo IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Информация о студенте:');
        DBMS_OUTPUT.PUT_LINE('Номер студенческого: ' || StudentNumber);
        DBMS_OUTPUT.PUT_LINE('Дата зачисления: ' || TO_CHAR(EnrollmentDate, 'DD.MM.YYYY'));
        DBMS_OUTPUT.PUT_LINE('Дата выпуска: ' || TO_CHAR(GraduationDate, 'DD.MM.YYYY'));
        DBMS_OUTPUT.PUT_LINE('ID группы: ' || GroupId);
    END;
END;

-- объектные таблицы
CREATE TABLE Groups_Obj OF GroupObj (
    GroupId PRIMARY KEY
);

CREATE TABLE Students_Obj OF StudentObj (
    StudentId PRIMARY KEY,
    GroupId REFERENCES Groups_Obj(GroupId)
);

-- заполнение
INSERT INTO Groups_Obj
SELECT 
    g.ID AS GroupId,
    g.GroupNumber,
    g.Specialty,
    g.FacultyId
FROM Groups g;

INSERT INTO Students_Obj
SELECT 
    s.ID AS StudentId,
    s.UserId,
    s.StudentNumber,
    s.EnrollmentDate,
    s.GraduationDate,
    s.GroupId
FROM Students s;


SELECT * FROM Groups_Obj;
SELECT * FROM Students_Obj;

-- объектные представления
CREATE OR REPLACE VIEW Groups_Obj_View OF GroupObj WITH OBJECT IDENTIFIER (GroupId) AS
SELECT 
    g.ID AS GroupId,
    g.GroupNumber,
    g.Specialty,
    g.FacultyId
FROM Groups g;

CREATE OR REPLACE VIEW Students_Obj_View OF StudentObj WITH OBJECT IDENTIFIER (StudentId) AS
SELECT 
    s.ID AS StudentId,
    s.UserId,
    s.StudentNumber,
    s.EnrollmentDate,
    s.GraduationDate,
    s.GroupId
FROM Students s;

--работа
DECLARE
    v_group GroupObj;
    v_student StudentObj;
BEGIN
    SELECT VALUE(g) INTO v_group 
    FROM Groups_Obj_View g 
    WHERE g.GroupNumber = '5' AND ROWNUM = 1;
    
    v_group.PrintGroupInfo();
    
    SELECT VALUE(s) INTO v_student 
    FROM Students_Obj_View s 
    WHERE s.StudentNumber = 'S1001' AND ROWNUM = 1;
    
    v_student.PrintStudentInfo();
    DBMS_OUTPUT.PUT_LINE('Длительность обучения: ' || FLOOR(v_student.GetStudyDuration()) || ' года');
END;


drop index idx_group_number;
-- Создаем индексы по атрибутам в объектной таблице Groups_Obj
CREATE INDEX idx_group_number ON Groups_Obj(GroupNumber);
CREATE INDEX idx_group_specialty ON Groups_Obj(Specialty);
CREATE INDEX idx_group_faculty ON Groups_Obj(FacultyId);

-- Создаем индексы по атрибутам в объектной таблице Students_Obj
CREATE INDEX idx_student_number ON Students_Obj(StudentNumber);
CREATE INDEX idx_student_group ON Students_Obj(GroupId);
CREATE INDEX idx_enrollment_date ON Students_Obj(EnrollmentDate);


-- Функция-обертка для метода GetStudyDuration
CREATE OR REPLACE FUNCTION get_study_duration_bitmap(s StudentObj) 
RETURN NUMBER DETERMINISTIC IS
BEGIN
    RETURN FLOOR(s.GetStudyDuration());
END;

-- индекс на основе метода объекта
CREATE BITMAP INDEX idx_bitmap_study_duration ON Students_Obj s (
    get_study_duration_bitmap(VALUE(s))
);

SET AUTOTRACE ON EXPLAIN;

SELECT * FROM Groups_Obj WHERE GroupNumber = 2;

EXPLAIN PLAN FOR

---------------------------------------------------------
select Specialty from Groups_Obj where Specialty = 'ПОИТ';


select * from TABLE(DBMS_XPLAN.DISPLAY);

EXPLAIN PLAN FOR
SELECT /*+ INDEX(Students_Obj, idx_bitmap_study_duration) */ 
       StudentNumber, 
       GetStudyDuration() 
FROM Students_Obj s
WHERE get_study_duration_bitmap(VALUE(s)) = 3;
select * from TABLE(DBMS_XPLAN.DISPLAY);


SET AUTOTRACE OFF;

EXPLAIN PLAN FOR
SELECT /*+ INDEX(Students_Obj, idx_bitmap_study_duration) */ 
       StudentNumber, 
       GetStudyDuration() 
FROM Students_Obj s
WHERE get_study_duration_bitmap(VALUE(s)) = 3;




-- 1. Удаляем все объекты в правильном порядке
BEGIN
   BEGIN EXECUTE IMMEDIATE 'DROP VIEW Students_Obj_View'; EXCEPTION WHEN OTHERS THEN NULL; END;
   BEGIN EXECUTE IMMEDIATE 'DROP VIEW Groups_Obj_View'; EXCEPTION WHEN OTHERS THEN NULL; END;
   
   BEGIN EXECUTE IMMEDIATE 'DROP TABLE Students_Obj CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
   BEGIN EXECUTE IMMEDIATE 'DROP TABLE Groups_Obj CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
   
   BEGIN EXECUTE IMMEDIATE 'DROP TYPE StudentObj FORCE'; EXCEPTION WHEN OTHERS THEN NULL; END;
   BEGIN EXECUTE IMMEDIATE 'DROP TYPE GroupObj FORCE'; EXCEPTION WHEN OTHERS THEN NULL; END;
END;
/

-- 2. Создаем объектный тип GroupObj
CREATE OR REPLACE TYPE GroupObj AS OBJECT (
    GroupId NUMBER,
    GroupNumber VARCHAR2(10),
    Specialty VARCHAR2(50),
    FacultyId NUMBER,
    
    CONSTRUCTOR FUNCTION GroupObj(p_GroupNumber VARCHAR2, p_Specialty VARCHAR2, p_FacultyId NUMBER)
        RETURN SELF AS RESULT,
    
    MAP MEMBER FUNCTION CompareGroups RETURN NUMBER,
    
    MEMBER FUNCTION GetGroupInfo RETURN VARCHAR2,
    
    MEMBER PROCEDURE PrintGroupInfo
);
/

-- 3. Тело типа GroupObj
CREATE OR REPLACE TYPE BODY GroupObj AS
    CONSTRUCTOR FUNCTION GroupObj(p_GroupNumber VARCHAR2, p_Specialty VARCHAR2, p_FacultyId NUMBER)
        RETURN SELF AS RESULT
    IS
    BEGIN
        SELF.GroupId := NULL;
        SELF.GroupNumber := p_GroupNumber;
        SELF.Specialty := p_Specialty;
        SELF.FacultyId := p_FacultyId;
        RETURN;
    END;
    
    MAP MEMBER FUNCTION CompareGroups RETURN NUMBER IS
    BEGIN
        RETURN TO_NUMBER(GroupNumber) * 1000 + LENGTH(Specialty);
    END;
    
    MEMBER FUNCTION GetGroupInfo RETURN VARCHAR2 IS
    BEGIN
        RETURN 'Группа ' || GroupNumber || ' (' || Specialty || ')';
    END;
    
    MEMBER PROCEDURE PrintGroupInfo IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Информация о группе:');
        DBMS_OUTPUT.PUT_LINE('Номер: ' || GroupNumber);
        DBMS_OUTPUT.PUT_LINE('Специальность: ' || Specialty);
        DBMS_OUTPUT.PUT_LINE('ID факультета: ' || FacultyId);
    END;
END;
/

-- 4. Создаем объектный тип StudentObj
CREATE OR REPLACE TYPE StudentObj AS OBJECT (
    StudentId NUMBER,
    UserId NUMBER,
    StudentNumber VARCHAR2(20),
    EnrollmentDate DATE,
    GraduationDate DATE,
    GroupId NUMBER, 
    
    CONSTRUCTOR FUNCTION StudentObj(p_UserId NUMBER, p_StudentNumber VARCHAR2, 
                                  p_EnrollmentDate DATE, p_GraduationDate DATE, p_GroupId NUMBER)
        RETURN SELF AS RESULT,
    
    ORDER MEMBER FUNCTION CompareStudents(other IN StudentObj) RETURN NUMBER,
    
    MEMBER FUNCTION GetStudyDuration RETURN NUMBER,
    
    MEMBER PROCEDURE PrintStudentInfo
);
/

-- 5. Тело типа StudentObj
CREATE OR REPLACE TYPE BODY StudentObj AS
    CONSTRUCTOR FUNCTION StudentObj(p_UserId NUMBER, p_StudentNumber VARCHAR2, 
                                  p_EnrollmentDate DATE, p_GraduationDate DATE, p_GroupId NUMBER)
        RETURN SELF AS RESULT
    IS
    BEGIN
        SELF.StudentId := NULL;
        SELF.UserId := p_UserId;
        SELF.StudentNumber := p_StudentNumber;
        SELF.EnrollmentDate := p_EnrollmentDate;
        SELF.GraduationDate := p_GraduationDate;
        SELF.GroupId := p_GroupId;
        RETURN;
    END;
    
    ORDER MEMBER FUNCTION CompareStudents(other IN StudentObj) RETURN NUMBER IS
    BEGIN
        IF SELF.StudentNumber < other.StudentNumber THEN RETURN -1;
        ELSIF SELF.StudentNumber = other.StudentNumber THEN RETURN 0;
        ELSE RETURN 1; END IF;
    END;
    
    MEMBER FUNCTION GetStudyDuration RETURN NUMBER IS
    BEGIN
        RETURN MONTHS_BETWEEN(GraduationDate, EnrollmentDate) / 12;
    END;
    
    MEMBER PROCEDURE PrintStudentInfo IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Информация о студенте:');
        DBMS_OUTPUT.PUT_LINE('Номер студенческого: ' || StudentNumber);
        DBMS_OUTPUT.PUT_LINE('Дата зачисления: ' || TO_CHAR(EnrollmentDate, 'DD.MM.YYYY'));
        DBMS_OUTPUT.PUT_LINE('Дата выпуска: ' || TO_CHAR(GraduationDate, 'DD.MM.YYYY'));
        DBMS_OUTPUT.PUT_LINE('ID группы: ' || GroupId);
    END;
END;
/

-- 6. Создаем объектные таблицы
CREATE TABLE Groups_Obj OF GroupObj (
    GroupId PRIMARY KEY
);

CREATE TABLE Students_Obj OF StudentObj (
    StudentId PRIMARY KEY,
    GroupId REFERENCES Groups_Obj(GroupId)
);

-- 7. Заполняем таблицы данными (пример)
INSERT INTO Groups_Obj VALUES (10, '101', 'ЛX', 10);
INSERT INTO Groups_Obj VALUES (2, '102', 'Математика', 10);
INSERT INTO Groups_Obj VALUES (3, '201', 'Физика', 20);

INSERT INTO Students_Obj VALUES (
    1, 100, 'S1001', 
    TO_DATE('01.09.2020', 'DD.MM.YYYY'), 
    TO_DATE('30.06.2024', 'DD.MM.YYYY'), 
    1
);
INSERT INTO Students_Obj VALUES (
    2, 101, 'S1002', 
    TO_DATE('01.09.2020', 'DD.MM.YYYY'), 
    TO_DATE('30.06.2025', 'DD.MM.YYYY'), 
    1
);
INSERT INTO Students_Obj VALUES (
    3, 102, 'S2001', 
    TO_DATE('01.09.2021', 'DD.MM.YYYY'), 
    TO_DATE('30.06.2025', 'DD.MM.YYYY'), 
    2
);

-- 8. Создаем обычные индексы
CREATE INDEX idx_group_number ON Groups_Obj(GroupNumber);
CREATE INDEX idx_group_specialty ON Groups_Obj(Specialty);
CREATE INDEX idx_group_faculty ON Groups_Obj(FacultyId);

CREATE INDEX idx_student_number ON Students_Obj(StudentNumber);
CREATE INDEX idx_student_group ON Students_Obj(GroupId);
CREATE INDEX idx_enrollment_date ON Students_Obj(EnrollmentDate);

-- 9. Создаем функции для bitmap индексов
-- Функция для длительности обучения студента (в годах)
CREATE OR REPLACE FUNCTION get_study_duration_years(s_id NUMBER) 
RETURN NUMBER DETERMINISTIC IS
  v_duration NUMBER;
BEGIN
  SELECT s.GetStudyDuration() INTO v_duration 
  FROM Students_Obj s 
  WHERE s.StudentId = s_id;
  RETURN FLOOR(v_duration);
END;
/

-- Функция для сравнения групп (из MAP функции)
CREATE OR REPLACE FUNCTION get_group_comparison(g_id NUMBER) 
RETURN NUMBER DETERMINISTIC IS
  v_comp NUMBER;
BEGIN
  SELECT g.CompareGroups() INTO v_comp 
  FROM Groups_Obj g 
  WHERE g.GroupId = g_id;
  RETURN v_comp;
END;
/

-- Bitmap индекс для длительности обучения студентов
CREATE BITMAP INDEX idx_bitmap_study_duration ON Students_Obj (
    get_study_duration_years(StudentId)
);

-- Bitmap индекс для сравнения групп
CREATE BITMAP INDEX idx_bitmap_group_compare ON Groups_Obj (
    get_group_comparison(GroupId)
);


ANALYZE TABLE Students_Obj COMPUTE STATISTICS;
ANALYZE TABLE Groups_Obj COMPUTE STATISTICS;




---------------------------
select Specialty from Groups_Obj where Specialty = 'ПОИТ';

SELECT /*+ INDEX(s idx_bitmap_study_duration) */ 
       s.StudentNumber, 
       s.GetStudyDuration() AS study_years
FROM Students_Obj s
WHERE get_study_duration_years(s.StudentId) = 1;
