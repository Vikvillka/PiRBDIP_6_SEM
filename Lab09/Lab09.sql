-- 1. коллекции для объектных типов
CREATE OR REPLACE TYPE StudentObj_List AS TABLE OF StudentObj;

CREATE OR REPLACE TYPE GroupObj_List AS TABLE OF GroupObj;


-- 2. тип для вложенной коллекции (группа со списком студентов)
CREATE OR REPLACE TYPE Group_With_Students AS OBJECT (
    group_data GroupObj,
    students StudentObj_List
);

CREATE OR REPLACE TYPE Group_With_Students_List AS TABLE OF Group_With_Students;


-- 3. с вложенными коллекциями
DECLARE
    v_groups_with_students Group_With_Students_List := Group_With_Students_List();
BEGIN
    -- коллекции группами с их студентами
    FOR group_rec IN (SELECT * FROM Groups_Obj WHERE ROWNUM <= 10) LOOP
        DECLARE
            v_students StudentObj_List := StudentObj_List();
        BEGIN
            -- получение всех студентов группы
            SELECT StudentObj(StudentId, UserId, StudentNumber, 
                            EnrollmentDate, GraduationDate, GroupId)
            BULK COLLECT INTO v_students
            FROM Students_Obj
            WHERE GroupId = group_rec.GroupId;
            
            -- добавление группу с ее студентами в основную коллекцию
            v_groups_with_students.EXTEND;
            v_groups_with_students(v_groups_with_students.LAST) := 
                Group_With_Students(
                    GroupObj(group_rec.GroupId, group_rec.GroupNumber, 
                            group_rec.Specialty, group_rec.FacultyId),
                    v_students);
        END;
    END LOOP;
    
    FOR i IN 1..v_groups_with_students.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE('Группа: ' || v_groups_with_students(i).group_data.GroupNumber || 
                            ' (' || v_groups_with_students(i).group_data.Specialty || ')');
        
        IF v_groups_with_students(i).students IS NOT NULL AND 
           v_groups_with_students(i).students.COUNT > 0 THEN
            DBMS_OUTPUT.PUT_LINE('  Студенты:');
            FOR j IN 1..v_groups_with_students(i).students.COUNT LOOP
                DBMS_OUTPUT.PUT_LINE('    ' || v_groups_with_students(i).students(j).StudentNumber || 
                                    ' - ' || ROUND(v_groups_with_students(i).students(j).GetStudyDuration(), 2) || ' лет обучения');
            END LOOP;
        ELSE
            DBMS_OUTPUT.PUT_LINE('  В группе нет студентов');
        END IF;
        DBMS_OUTPUT.PUT_LINE('--------------------------------');
    END LOOP;
END;


SELECT * FROM Groups_Obj;
SELECT * FROM Students_Obj;

-- 4. наличия элемента в коллекции 
DECLARE
    v_groups GroupObj_List := GroupObj_List();
    v_test_group GroupObj := GroupObj(1, '5', 'ПОИТ', 1);
    v_is_member BOOLEAN;
BEGIN
    -- заполняем коллекцию группами
    SELECT GroupObj(GroupId, GroupNumber, Specialty, FacultyId)
    BULK COLLECT INTO v_groups
    FROM Groups_Obj;
    
    v_is_member := v_test_group MEMBER OF v_groups;
    
    IF v_is_member THEN
        DBMS_OUTPUT.PUT_LINE('Группа найдена в коллекции');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Группа НЕ найдена в коллекции');
    END IF;
END;


-- 5. поиск пустых коллекций 
DECLARE
    v_groups_with_students Group_With_Students_List := Group_With_Students_List();
    v_empty_collections_count NUMBER := 0;
BEGIN
    -- коллекцию группами с их студентами
    FOR group_rec IN (SELECT * FROM Groups_Obj WHERE ROWNUM <= 10) LOOP
        DECLARE
            v_students StudentObj_List := StudentObj_List();
        BEGIN
            SELECT StudentObj(StudentId, UserId, StudentNumber, 
                            EnrollmentDate, GraduationDate, GroupId)
            BULK COLLECT INTO v_students
            FROM Students_Obj
            WHERE GroupId = group_rec.GroupId;
            
            v_groups_with_students.EXTEND;
            v_groups_with_students(v_groups_with_students.LAST) := 
                Group_With_Students(
                    GroupObj(group_rec.GroupId, group_rec.GroupNumber, 
                            group_rec.Specialty, group_rec.FacultyId),
                    v_students);
        END;
    END LOOP;

    -- поиск группы без студентов
    FOR i IN 1..v_groups_with_students.COUNT LOOP
        IF v_groups_with_students(i).students IS NULL OR 
           v_groups_with_students(i).students.COUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Группа ' || v_groups_with_students(i).group_data.GroupNumber || 
                                ' не имеет студентов');
            v_empty_collections_count := v_empty_collections_count + 1;
        END IF;
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Всего пустых коллекций студентов: ' || v_empty_collections_count);
END;


-- Преобразование вложенной коллекции в реляционные данные
DECLARE
    v_groups_with_students Group_With_Students_List := Group_With_Students_List();
BEGIN
    FOR group_rec IN (SELECT * FROM Groups_Obj WHERE ROWNUM <= 5) LOOP
        DECLARE
            v_students StudentObj_List := StudentObj_List();
        BEGIN
            SELECT StudentObj(StudentId, UserId, StudentNumber, 
                            EnrollmentDate, GraduationDate, GroupId)
            BULK COLLECT INTO v_students
            FROM Students_Obj
            WHERE GroupId = group_rec.GroupId;
            
            v_groups_with_students.EXTEND;
            v_groups_with_students(v_groups_with_students.LAST) := 
                Group_With_Students(
                    GroupObj(group_rec.GroupId, group_rec.GroupNumber, 
                            group_rec.Specialty, group_rec.FacultyId),
                    v_students);
        END;
    END LOOP;
    
    -- Преобразование в реляционные данные
    DBMS_OUTPUT.PUT_LINE('Группа (ID | Номер | Специальность) => Студенты (ID | Номер | Годы обучения)');
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------');
    
    FOR i IN 1..v_groups_with_students.COUNT LOOP
        FOR j IN 1..v_groups_with_students(i).students.COUNT LOOP
            DBMS_OUTPUT.PUT_LINE(
                v_groups_with_students(i).group_data.GroupId || ' | ' || 
                v_groups_with_students(i).group_data.GroupNumber || ' | ' || 
                v_groups_with_students(i).group_data.Specialty || ' => ' ||
                v_groups_with_students(i).students(j).StudentId || ' | ' ||
                v_groups_with_students(i).students(j).StudentNumber || ' | ' ||
                ROUND(v_groups_with_students(i).students(j).GetStudyDuration(), 2)
            );
        END LOOP;
        
        IF v_groups_with_students(i).students.COUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE(
                v_groups_with_students(i).group_data.GroupId || ' | ' || 
                v_groups_with_students(i).group_data.GroupNumber || ' | ' || 
                v_groups_with_students(i).group_data.Specialty || ' => В группе нет студентов'
            );
        END IF;
    END LOOP;
END;


-- 6. BULK операции для студентов
DECLARE
    TYPE id_array IS TABLE OF Students_Obj.StudentId%TYPE;
    TYPE number_array IS TABLE OF Students_Obj.StudentNumber%TYPE;
    v_student_ids id_array;
    v_student_numbers number_array;
BEGIN
    -- Получаем ID студентов определенной группы
    SELECT StudentId BULK COLLECT INTO v_student_ids
    FROM Students_Obj
    WHERE GroupId = 2;  
    
    -- изменяем номера студенческих билетов
    v_student_numbers := number_array();
    v_student_numbers.EXTEND(v_student_ids.COUNT);
    
    FORALL i IN 1..v_student_ids.COUNT
        UPDATE Students_Obj
        SET StudentNumber = 'NEW-' || StudentNumber
        WHERE StudentId = v_student_ids(i);
    
    DBMS_OUTPUT.PUT_LINE('Обновлено ' || SQL%ROWCOUNT || ' записей студентов');
    
    -- новые номера студенческих
    FOR i IN 1..v_student_ids.COUNT LOOP
        SELECT StudentNumber INTO v_student_numbers(i)
        FROM Students_Obj
        WHERE StudentId = v_student_ids(i);
        
        DBMS_OUTPUT.PUT_LINE('Студент ID: ' || v_student_ids(i) || 
                            ', Новый номер: ' || v_student_numbers(i));
    END LOOP;
END;
