CREATE TABLESPACE lob_ts
DATAFILE 'D:\6_SEM_LABS\PiRBDI\Lab10\tablespace_lab10' 
SIZE 100M 
AUTOEXTEND ON 
NEXT 10M 
MAXSIZE UNLIMITED
EXTENT MANAGEMENT LOCAL 
SEGMENT SPACE MANAGEMENT AUTO;

CREATE OR REPLACE DIRECTORY doc_dir AS 'D:\6_SEM_LABS\PiRBDI\Lab10\external_docs';

GRANT READ ON DIRECTORY doc_dir TO C##BVA;


GRANT CREATE SESSION, CREATE TABLE, CREATE PROCEDURE TO C##BVA;
GRANT EXECUTE ON DBMS_LOB TO C##BVA;

-- Подключение как C##BVA

-- с LOB-столбцами
CREATE TABLE employee_docs (
    employee_id NUMBER PRIMARY KEY,
    employee_name VARCHAR2(100),
    foto BLOB,
    doc_file BFILE,
    doc_description VARCHAR2(200),
    foto_description VARCHAR2(200)
) 
LOB(foto) STORE AS SECUREFILE (
    TABLESPACE lob_ts
    ENABLE STORAGE IN ROW
    CHUNK 8192
    COMPRESS HIGH
    CACHE
);

SELECT * FROM ALL_DIRECTORIES WHERE DIRECTORY_NAME = 'DOC_DIR';

DECLARE
    v_blob BLOB;
    v_bfile BFILE;
    v_src_offset NUMBER := 1;
    v_dest_offset NUMBER := 1;
BEGIN
    INSERT INTO employee_docs (employee_id, employee_name, foto, doc_file, doc_description, foto_description)
    VALUES (4, 'Иванов Иван4', EMPTY_BLOB(), NULL, 'Документ Word', 'Фото сотрудника')
    RETURNING foto INTO v_blob;
    
    v_bfile := BFILENAME('DOC_DIR', 'photo.jpg');
    DBMS_LOB.FILEOPEN(v_bfile, DBMS_LOB.FILE_READONLY);
    DBMS_LOB.LOADBLOBFROMFILE(
        dest_lob    => v_blob,
        src_bfile   => v_bfile,
        amount      => DBMS_LOB.GETLENGTH(v_bfile),
        dest_offset => v_dest_offset,
        src_offset  => v_src_offset
    );
    DBMS_LOB.FILECLOSE(v_bfile);
    
    COMMIT;
    
    UPDATE employee_docs
    SET doc_file = BFILENAME('DOC_DIR', 'test.docx')
    WHERE employee_id = 3;
    
    COMMIT;
END;

select * from employee_docs;

commit;