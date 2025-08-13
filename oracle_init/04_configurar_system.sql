-- Asegurarse de estar en la PDB correcta
ALTER SESSION SET CONTAINER = XEPDB1;

-- Crear un procedimiento para que SYSTEM pueda crear usuarios con todos los privilegios
CREATE OR REPLACE PROCEDURE SYSTEM.crear_usuario_completo(
    p_username IN VARCHAR2,
    p_password IN VARCHAR2
) 
AS
BEGIN
    -- Intentar eliminar el usuario si ya existe
    BEGIN
        EXECUTE IMMEDIATE 'DROP USER ' || p_username || ' CASCADE';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -1918 THEN  -- ORA-01918: user does not exist
                RAISE;
            END IF;
    END;
    
    -- Crear el usuario
    EXECUTE IMMEDIATE 'CREATE USER ' || p_username || ' IDENTIFIED BY "' || p_password || '"';
    
    -- Otorgar privilegios básicos
    EXECUTE IMMEDIATE 'GRANT CREATE SESSION TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT CONNECT, RESOURCE TO ' || p_username;
    
    -- Otorgar cuota ilimitada en el tablespace USERS
    EXECUTE IMMEDIATE 'ALTER USER ' || p_username || ' QUOTA UNLIMITED ON USERS';
    
    -- Otorgar rol DBA
    EXECUTE IMMEDIATE 'GRANT DBA TO ' || p_username;
    
    -- Otorgar privilegios para crear cualquier objeto
    EXECUTE IMMEDIATE 'GRANT CREATE ANY TABLE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT CREATE ANY VIEW TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT CREATE ANY PROCEDURE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT CREATE ANY TRIGGER TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT CREATE ANY SEQUENCE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT CREATE ANY INDEX TO ' || p_username;
    
    -- Otorgar privilegios para manipular datos
    EXECUTE IMMEDIATE 'GRANT SELECT ANY TABLE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT INSERT ANY TABLE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT UPDATE ANY TABLE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT DELETE ANY TABLE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT EXECUTE ANY PROCEDURE TO ' || p_username;
    
    -- Otorgar privilegios para administrar usuarios
    EXECUTE IMMEDIATE 'GRANT CREATE USER TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT ALTER USER TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT DROP USER TO ' || p_username;
    
    -- Otorgar privilegios para administrar roles
    EXECUTE IMMEDIATE 'GRANT CREATE ROLE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT DROP ANY ROLE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT GRANT ANY ROLE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT GRANT ANY PRIVILEGE TO ' || p_username;
    
    -- Otorgar privilegios SYSDBA y SYSOPER
    EXECUTE IMMEDIATE 'GRANT SYSDBA TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT SYSOPER TO ' || p_username;
    
    -- Otorgar privilegios para importar/exportar datos
    EXECUTE IMMEDIATE 'GRANT IMP_FULL_DATABASE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT EXP_FULL_DATABASE TO ' || p_username;
    
    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('Usuario ' || p_username || ' creado con todos los privilegios posibles.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al crear el usuario: ' || SQLERRM);
        RAISE;
END;
/

-- Crear un ejemplo de usuario con todos los privilegios (PRACTICA)
BEGIN
    SYSTEM.crear_usuario_completo('PRACTICA', '12345678');
END;
/

-- Instrucciones de uso
SELECT 'El procedimiento SYSTEM.crear_usuario_completo ha sido creado correctamente.' FROM DUAL;
SELECT 'Ahora para crear un nuevo usuario con todos los privilegios, simplemente ejecuta:' FROM DUAL;
SELECT 'BEGIN' FROM DUAL;
SELECT '    SYSTEM.crear_usuario_completo(''NOMBRE_USUARIO'', ''CONTRASEÑA'');' FROM DUAL;
SELECT 'END;' FROM DUAL;
SELECT '/' FROM DUAL; 