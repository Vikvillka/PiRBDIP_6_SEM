
-- Удаляем существующие объекты, если они есть
IF EXISTS (SELECT * FROM sys.procedures WHERE name = 'get_xml_value')
    DROP PROCEDURE get_xml_value;
GO

IF EXISTS (SELECT * FROM sys.procedures WHERE name = 'insert_univer_xml')
    DROP PROCEDURE insert_univer_xml;
GO

IF EXISTS (SELECT * FROM sys.procedures WHERE name = 'generate_univer_xml')
    DROP PROCEDURE generate_univer_xml;
GO

IF EXISTS (SELECT * FROM sys.indexes WHERE name = 'xml_univer_idx' AND object_id = OBJECT_ID('Report'))
    DROP INDEX xml_univer_idx ON Report;
GO

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Report')
    DROP TABLE Report;
GO

-- 1.
CREATE TABLE Report(
    id INT PRIMARY KEY IDENTITY(1, 1),
    xmlData XML
);

select * from Report;
delete from Report;

-- 2 генерации XML
CREATE OR ALTER PROCEDURE generate_univer_xml @xml XML OUT AS
BEGIN
    SET @xml = (
        SELECT 
            GETDATE() AS timestamp,
            (SELECT 
                f.Name AS "FacultyName",
                p.Name AS "PulpitName",
                s.Name AS "SubjectName"
            FROM Faculty f
            JOIN Pulpit p ON f.Id = p.FacultyId
            JOIN Subject s ON p.Id = s.PulpitId
            FOR XML PATH('Department'), TYPE),
            
            (SELECT 
                u.FirstName + ' ' + u.LastName AS "TeacherName",
                t.Position AS "Position",
                COUNT(ts.SubjectId) AS "SubjectsCount"
            FROM Teacher t
            JOIN [User] u ON t.UserId = u.Id
            LEFT JOIN Teacher_Subject ts ON t.Id = ts.TeacherId
            GROUP BY u.FirstName, u.LastName, t.Position
            FOR XML PATH('Teacher'), TYPE),
            
            (SELECT 
                g.GroupNumber AS "GroupNumber",
                COUNT(s.Id) AS "StudentsCount",
                AVG(CAST(a.Grade AS FLOAT)) AS "AvgGrade"
            FROM [Group] g
            LEFT JOIN Student s ON g.Id = s.GroupId
            LEFT JOIN Attestation a ON s.Id = a.StudentId
            GROUP BY g.GroupNumber
            FOR XML PATH('GroupStats'), TYPE)
        FOR XML PATH('Data'), ROOT('UniversityReport'), TYPE
    );
END;


-- 3. вставки XML
CREATE OR ALTER PROCEDURE insert_univer_xml AS
BEGIN
    DECLARE @xmlR XML;
    EXEC generate_univer_xml @xml = @xmlR OUT;
    INSERT INTO Report VALUES(@xmlR);
    SELECT @xmlR AS GeneratedXML;
END;

EXEC insert_univer_xml;


SELECT * FROM  Report;

-- 4. 
CREATE PRIMARY XML INDEX xml_univer_idx ON Report(xmlData);

SELECT 
    r.id,
    r.xmlData.value('(/UniversityReport/Data/Teacher/TeacherName/text())[1]', 'nvarchar(max)') AS FirstTeacher
FROM Report r;

-- 5. 
CREATE OR ALTER PROCEDURE get_value_xml @path NVARCHAR(MAX) AS
BEGIN
    DECLARE @query NVARCHAR(MAX);
    SET @query = 'SELECT r.id, r.xmlData.value(''(' + @path + ')[1]'', ''nvarchar(max)'') AS ExtractedValue FROM Report r;';
    EXEC sp_executesql @query;
END;

EXEC get_value_xml '/UniversityReport/Data/Teacher/TeacherName/text()';
