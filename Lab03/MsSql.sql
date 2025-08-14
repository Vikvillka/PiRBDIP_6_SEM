USE univer;
GO

-- Очистка таблиц (если нужно)
-- Удаление данных в правильном порядке для соблюдения ограничений внешнего ключа
DELETE FROM Attestation;
DELETE FROM Group_Subject;
DELETE FROM Teacher_Subject;
DELETE FROM Schedule_Teacher;
DELETE FROM Schedule;
DELETE FROM Student;
DELETE FROM Teacher;
DELETE FROM [User];
DELETE FROM Subject;
DELETE FROM Pulpit;
DELETE FROM [Group];
DELETE FROM Faculty;
GO

-- Заполнение таблицы Faculty (Факультеты)
INSERT INTO Faculty (Name) VALUES
('Факультет компьютерных наук'),
('Инженерный факультет'),
('Экономический факультет'),
('Гуманитарный факультет');
GO

-- Заполнение таблицы Pulpit (Кафедры)
INSERT INTO Pulpit (Name, FacultyId) VALUES
('Кафедра информатики', 1),
('Кафедра программирования', 1),
('Кафедра математики', 2),
('Кафедра экономики', 3),
('Кафедра иностранных языков', 4);
GO

-- Заполнение таблицы Subject (Предметы)
INSERT INTO Subject (Name, PulpitId) VALUES
('Базы данных', 1),
('Алгоритмы и структуры данных', 2),
('Математический анализ', 3),
('Теория вероятностей', 3),
('Микроэкономика', 4),
('Английский язык', 5);
GO

-- Заполнение таблицы Group (Группы)
INSERT INTO [Group] (GroupNumber, Specialty, FacultyId, Course) VALUES
('CS-101', 'Компьютерные науки', 1, 1),
('CS-201', 'Искусственный интеллект', 1, 2),
('ENG-101', 'Инженерное дело', 2, 1),
('ECO-101', 'Экономика', 3, 1);
GO

-- Заполнение таблицы User (Пользователи)
INSERT INTO [User] (FirstName, LastName, MiddleName, Password, Email, Phone, Role) VALUES
-- Администраторы
('Иван', 'Иванов', 'Иванович', 'admin123', 'admin1@univer.ru', '79101111111', 'admin'),
('Петр', 'Петров', 'Петрович', 'admin456', 'admin2@univer.ru', '79102222222', 'admin'),
-- Преподаватели
('Алексей', 'Сидоров', 'Алексеевич', 'teacher123', 'sidorov@univer.ru', '79103333333', 'teacher'),
('Мария', 'Смирнова', 'Ивановна', 'teacher456', 'smirnova@univer.ru', '79104444444', 'teacher'),
('Ольга', 'Кузнецова', 'Петровна', 'teacher789', 'kuznetsova@univer.ru', '79105555555', 'teacher'),
-- Студенты
('Дмитрий', 'Васильев', 'Сергеевич', 'student123', 'vasiliev@univer.ru', '79106666666', 'student'),
('Анна', 'Павлова', 'Дмитриевна', 'student456', 'pavlova@univer.ru', '79107777777', 'student'),
('Сергей', 'Николаев', 'Андреевич', 'student789', 'nikolaev@univer.ru', '79108888888', 'student'),
('Елена', 'Федорова', 'Викторовна', 'student012', 'fedorova@univer.ru', '79109999999', 'student');
GO

-- Заполнение таблицы Teacher (Преподаватели)
INSERT INTO Teacher (UserId, Position, PulpitId) VALUES
(3, 'Доцент', 1),
(4, 'Профессор', 2),
(5, 'Старший преподаватель', 5);
GO

-- Заполнение таблицы Student (Студенты)
INSERT INTO Student (UserId, StudentNumber, EnrollmentDate, GraduationDate, GroupId) VALUES
(6, 'CS-2023-001', '2023-09-01', '2027-06-30', 1),
(7, 'CS-2023-002', '2023-09-01', '2027-06-30', 1),
(8, 'CS-2022-001', '2022-09-01', '2026-06-30', 2),
(9, 'ENG-2023-001', '2023-09-01', '2027-06-30', 3);
GO

-- Заполнение таблицы Teacher_Subject (Преподаватели-Предметы)
INSERT INTO Teacher_Subject (TeacherId, SubjectId, PulpitId) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 2, 2),
(3, 6, 5);
GO

-- Заполнение таблицы Group_Subject (Группы-Предметы)
INSERT INTO Group_Subject (GroupId, SubjectId) VALUES
(1, 1),
(1, 2),
(1, 6),
(2, 2),
(3, 3),
(3, 4);
GO

-- Заполнение таблицы Schedule (Расписание)
INSERT INTO Schedule (SubjectId, GroupId, Time, Date, Auditorium) VALUES
(1, 1, '09:00:00', '2024-05-15', 'А-101'),
(2, 1, '10:30:00', '2024-05-15', 'А-102'),
(6, 1, '12:00:00', '2024-05-16', 'Б-201'),
(2, 2, '14:00:00', '2024-05-16', 'А-103'),
(3, 3, '09:00:00', '2024-05-17', 'В-301');
GO

-- Заполнение таблицы Schedule_Teacher (Преподаватели-Расписание)
INSERT INTO Schedule_Teacher (ScheduleId, TeacherId) VALUES
(1, 1),
(2, 1),
(3, 3),
(4, 2),
(5, 1);
GO

-- Заполнение таблицы Attestation (Аттестация)
INSERT INTO Attestation (StudentId, SubjectId, Grade, AttestationDate) VALUES
(1, 1, 8, '2024-01-20'),
(1, 2, 9, '2024-01-22'),
(2, 1, 7, '2024-01-20'),
(2, 2, 8, '2024-01-22'),
(3, 2, 9, '2024-01-23'),
(4, 3, 7, '2024-01-25');
GO




DELETE FROM Attestation;  
DELETE FROM Student;       
DELETE FROM Teacher;      
DELETE FROM [User];       
drop table [User];

DELETE FROM [User];
DBCC CHECKIDENT ('[User]', RESEED, 0);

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

drop table [User];
GO
select * from [User];
ALTER TABLE [User]
ADD HierarchyNode HIERARCHYID NULL;


INSERT INTO [User] (FirstName, LastName, MiddleName, Password, Email, Phone, Role)
VALUES 
    ('Admin', 'Super', 'User', 'adminpass', 'admin@example.com', '1234567890', 'admin'), 
    ('Teacher1', 'Smith', 'John', 'teacherpass', 'teacher1@example.com', '1234567891', 'teacher'), 
    ('Teacher2', 'Brown', 'Alice', 'teacherpass', 'teacher2@example.com', '1234567892', 'teacher'), 
    ('Student1', 'Doe', 'Jane', 'studentpass', 'student1@example.com', '1234567893', 'student'), 
    ('Student2', 'Black', 'Mike', 'studentpass', 'student2@example.com', '1234567894', 'student'), 
    ('Student3', 'White', 'Emma', 'studentpass', 'student3@example.com', '1234567895', 'student'); 

--  Установка иерархии
UPDATE [User] SET HierarchyNode = HIERARCHYID::GetRoot() WHERE Id = 1; 

UPDATE [User] SET HierarchyNode = HIERARCHYID::Parse('/1/') WHERE Id = 2; 
UPDATE [User] SET HierarchyNode = HIERARCHYID::Parse('/2/') WHERE Id = 3; 

UPDATE [User] SET HierarchyNode = HIERARCHYID::Parse('/1/1/') WHERE Id = 4; 
UPDATE [User] SET HierarchyNode = HIERARCHYID::Parse('/1/2/') WHERE Id = 5; 

UPDATE [User] SET HierarchyNode = HIERARCHYID::Parse('/2/1/') WHERE Id = 6; 
GO

SELECT *, HierarchyNode.ToString() as HierarchyString FROM [User];
GO

--------------------------------------------------------------
--2.	Создать процедуру, которая отобразит все подчиненные узлы с указанием уровня иерархии (параметр – значение узла).
CREATE OR ALTER PROCEDURE DisplaySubordinates
    @NodeHierarchy HIERARCHYID
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        Id, 
        FirstName, 
        LastName, 
        Role,
        HierarchyNode.ToString() AS HierarchyPath,
        HierarchyNode.GetLevel() AS HierarchyLevel  
    FROM [User]
    WHERE HierarchyNode.IsDescendantOf(@NodeHierarchy) = 1
    ORDER BY HierarchyNode;
END;
GO


DECLARE @AdminNode HIERARCHYID;
SELECT @AdminNode = HierarchyNode FROM [User] WHERE Id = 2;
EXEC DisplaySubordinates @AdminNode;
go

---------------------------------------------------------------------
--3.	Создать процедуру, которая добавит подчиненный узел (параметр – значение родительского узла).
CREATE OR ALTER PROCEDURE AddSubordinateNode
    @ParentHierarchy HIERARCHYID,
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50),
    @MiddleName NVARCHAR(50),
    @Password NVARCHAR(255),
    @Email NVARCHAR(100),
    @Phone NVARCHAR(15),
    @Role NVARCHAR(20)
AS
BEGIN
    DECLARE @NewNode HIERARCHYID;
    DECLARE @LastChild HIERARCHYID;

    BEGIN TRY
        SELECT @LastChild = MAX(HierarchyNode)
        FROM [User]
        WHERE HierarchyNode.GetAncestor(1) = @ParentHierarchy;

        IF @LastChild IS NULL
        BEGIN
            SET @NewNode = @ParentHierarchy.GetDescendant(NULL, NULL);
        END
        ELSE
        BEGIN
            SET @NewNode = @ParentHierarchy.GetDescendant(@LastChild, NULL);
        END

        INSERT INTO [User] (HierarchyNode, FirstName, LastName, MiddleName, Password, Email, Phone, Role)
        VALUES (@NewNode, @FirstName, @LastName, @MiddleName, @Password, @Email, @Phone, @Role);
    END TRY
    BEGIN CATCH
        PRINT 'Ошибка: Невозможно добавить уже существующую иерархию.';
        PRINT ERROR_MESSAGE();
    END CATCH
END;
GO


DECLARE @ParentHierarchy HIERARCHYID = '/2/1/'; 
EXEC AddSubordinateNode @ParentHierarchy, 'TEST6', 'Иванов2', 'Иванович', 'passwrd123', 'ivfFDSFD44dв223вввв@mail.com', '1999567', 'student';

SELECT *, HierarchyNode.ToString() as HierarchyString FROM [User];
GO
select * from [User];

--4.	Создать процедуру, которая переместит всех подчиненных 
--(первый параметр – значение родительского узла, подчиненные которого будут перемещаться, 
--второй параметр – значение нового родительского узла).
drop procedure MoveSubordinates;
DROP PROCEDURE IF EXISTS MoveSubordinates;
GO

CREATE OR ALTER PROCEDURE MoveSubordinates
    @OldParentHierarchy HIERARCHYID,
    @NewParentHierarchy HIERARCHYID
AS
BEGIN
    DECLARE @NewChildNode HIERARCHYID;
    DECLARE @MaxChildNode HIERARCHYID;
    DECLARE @CurrentChildNode HIERARCHYID;
    DECLARE @ChildNodesCursor CURSOR;

    BEGIN TRY
        SET @ChildNodesCursor = CURSOR FOR
        SELECT HierarchyNode
        FROM [User]
        WHERE HierarchyNode.GetAncestor(1) = @OldParentHierarchy
        ORDER BY HierarchyNode;

        OPEN @ChildNodesCursor;

        FETCH NEXT FROM @ChildNodesCursor INTO @CurrentChildNode;
        WHILE @@FETCH_STATUS = 0
        BEGIN
            -- Получаем максимальный дочерний узел нового родителя
            SELECT @MaxChildNode = MAX(HierarchyNode)
            FROM [User]
            WHERE HierarchyNode.GetAncestor(1) = @NewParentHierarchy;

            -- Создаем новый дочерний узел
            SET @NewChildNode = @NewParentHierarchy.GetDescendant(@MaxChildNode, NULL);

            -- Перемещаем текущий дочерний узел
            UPDATE [User]
            SET HierarchyNode = @NewChildNode
            WHERE HierarchyNode = @CurrentChildNode;

            FETCH NEXT FROM @ChildNodesCursor INTO @CurrentChildNode;
        END;

        CLOSE @ChildNodesCursor;
        DEALLOCATE @ChildNodesCursor;

        PRINT 'Узлы успешно перемещены.';
    END TRY
    BEGIN CATCH
        PRINT 'Ошибка: Невозможно переместить узлы.';
        PRINT ERROR_MESSAGE(); -- Выводим сообщение об ошибке
    END CATCH
END;
GO
--DECLARE @OldParentNode HIERARCHYID;
--DECLARE @NewParentNode HIERARCHYID;

--SET @OldParentNode = (SELECT HierarchyNode FROM [User] WHERE Id = 2); 
--SET @NewParentNode = (SELECT HierarchyNode FROM [User] WHERE Id = 3); 

--EXEC MoveSubordinates @OldParentHierarchy = @OldParentNode, @NewParentHierarchy = @NewParentNode;


CREATE OR ALTER PROCEDURE MOVE_CATEGORY_CHAIN @AncestorOld hierarchyid, @AncestorNew hierarchyid
AS
BEGIN
    DECLARE @HierDepthChild hierarchyid;
    DECLARE @HierDeptNew hierarchyid;
    DECLARE @ParentAge NVARCHAR(10);
 
    DECLARE CURSOR_DESCENDANT CURSOR FOR
        SELECT HierarchyNode FROM [User]
        WHERE HierarchyNode.GetAncestor(1) = @AncestorOld;
 
    OPEN CURSOR_DESCENDANT;
    FETCH NEXT FROM CURSOR_DESCENDANT INTO @HierDepthChild;
 
 
    WHILE @@FETCH_STATUS = 0
        BEGIN
            DECLARE @Retry INT = 0;
            DECLARE @MaxRetry INT = 3;
 
            WHILE @Retry < @MaxRetry
                BEGIN
                    BEGIN TRY
                        SELECT @HierDeptNew = @AncestorNew.GetDescendant(MAX(HierarchyNode), NULL)
                        FROM [User] WHERE HierarchyNode.GetAncestor(1) = @AncestorNew;
 
                        UPDATE [User] SET HierarchyNode = HierarchyNode.GetReparentedValue(@HierDepthChild, @HierDeptNew)
                        WHERE HierarchyNode.IsDescendantOf(@HierDepthChild) = 1;
 
                        BREAK;
                    END TRY
                    BEGIN CATCH
                        SET @Retry += 1;
 
                        IF @Retry = @MaxRetry
                            BEGIN
                                THROW;
                            END;
                    END CATCH;
                END;
 
            FETCH NEXT FROM CURSOR_DESCENDANT INTO @HierDepthChild;
        END;
 
    CLOSE CURSOR_DESCENDANT;
    DEALLOCATE CURSOR_DESCENDANT;
END;

EXEC MOVE_CATEGORY_CHAIN '/1/' , '/2/';

SELECT *, HierarchyNode.ToString() as HierarchyString FROM [User];

delete from [User] where id = 8;
