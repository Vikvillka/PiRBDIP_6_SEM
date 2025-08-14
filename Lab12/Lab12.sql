-- 1. Создаем таблицу Report в Oracle
CREATE TABLE Report (
    id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    xmlData XMLTYPE
);

-- Очистка таблицы (если нужно)
DELETE FROM Report;
COMMIT;

CREATE TABLE Teacher_Subjects (
    Id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    TeacherId NUMBER,
    SubjectId NUMBER,
    PulpitId NUMBER,
    CONSTRAINT fk_Teacher_Subject FOREIGN KEY (TeacherId) REFERENCES Teachers(Id),
    CONSTRAINT fk_Subject_Subject FOREIGN KEY (SubjectId) REFERENCES Subjects(Id),
    CONSTRAINT fk_Pulpit_Subject FOREIGN KEY (PulpitId) REFERENCES Pulpits(Id)
);

select xmldata from Report;



-- 2. Процедура генерации XML в Oracle
CREATE OR REPLACE PROCEDURE generate_univer_xml(p_xml OUT XMLTYPE) IS
BEGIN
    SELECT XMLELEMENT("UniversityReport",
             XMLELEMENT("timestamp", SYSTIMESTAMP),
             XMLELEMENT("Data",
               (SELECT XMLAGG(
                  XMLELEMENT("Department",
                    XMLFOREST(
                      f.Name AS "FacultyName",
                      p.Name AS "PulpitName",
                      s.Name AS "SubjectName"
                    )
                  )
                ) FROM Faculties f
                JOIN Pulpits p ON f.Id = p.FacultyId
                JOIN Subjects s ON p.Id = s.PulpitId
                WHERE ROWNUM <= 5), -- Ограничение для теста
                
               (SELECT XMLAGG(
                  XMLELEMENT("Teacher",
                    XMLFOREST(
                      u.FirstName || ' ' || u.LastName AS "TeacherName",
                      t.Position AS "Position",
                      (SELECT COUNT(*) FROM Teacher_Subjects ts WHERE ts.TeacherId = t.Id) AS "SubjectsCount"
                    )
                  )
                ) FROM Teachers t
                JOIN Users u ON t.UserId = u.Id
                WHERE ROWNUM <= 5), -- Ограничение для теста
                
               (SELECT XMLAGG(
                  XMLELEMENT("GroupStats",
                    XMLFOREST(
                      g.GroupNumber AS "GroupNumber",
                      (SELECT COUNT(*) FROM Students s WHERE s.GroupId = g.Id) AS "StudentsCount",
                      (SELECT AVG(a.Grade) FROM Students s 
                       JOIN Attestations a ON s.Id = a.StudentId
                       WHERE s.GroupId = g.Id) AS "AvgGrade"
                    )
                  )
                ) FROM Groups g
                WHERE ROWNUM <= 5) -- Ограничение для теста
             )
           )
    INTO p_xml
    FROM DUAL;
END;
/

-- 3. Процедура вставки XML в Oracle
CREATE OR REPLACE PROCEDURE insert_univer_xml IS
    v_xml XMLTYPE;
BEGIN
    generate_univer_xml(v_xml);
    INSERT INTO Report(xmlData) VALUES(v_xml);
    COMMIT;
    
    -- Вывод результата
    DBMS_OUTPUT.PUT_LINE('XML успешно добавлен в таблицу Report');
    DBMS_OUTPUT.PUT_LINE('ID новой записи: ' || SQL%ROWCOUNT);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Ошибка: ' || SQLERRM);
        ROLLBACK;
END;
/

-- Выполняем вставку
EXEC insert_univer_xml;

-- 4. Создаем XML индекс в Oracle
CREATE INDEX xml_univer_idx ON Report(xmlData)
INDEXTYPE IS XDB.XMLINDEX;

-- Проверка данных после создания индекса
SELECT 
    id,
    EXTRACTVALUE(xmlData, '/UniversityReport/Data/Department[1]/FacultyName') AS FirstFaculty
FROM Report;

-- 5. Процедура извлечения значений из XML в Oracle
CREATE OR REPLACE PROCEDURE get_value_xml(p_path IN VARCHAR2) IS
    v_count NUMBER;
BEGIN
    -- Проверяем наличие данных
    SELECT COUNT(*) INTO v_count FROM Report;
    
    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Нет данных в таблице Report');
        RETURN;
    END IF;
    
    -- Выводим результат
    FOR r IN (
        SELECT 
            id,
            EXTRACTVALUE(xmlData, p_path) AS extracted_value
        FROM Report
    ) LOOP
        DBMS_OUTPUT.PUT_LINE('ID: ' || r.id || ', Значение: ' || r.extracted_value);
    END LOOP;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Ошибка при извлечении данных: ' || SQLERRM);
END;
/


EXEC get_value_xml('/UniversityReport/Data/Department[1]/FacultyName');