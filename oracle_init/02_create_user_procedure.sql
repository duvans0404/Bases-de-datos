-- Asegurarse de estar en la PDB correcta
ALTER SESSION SET CONTAINER = XEPDB1;

-- Crear un procedimiento para que helem pueda crear usuarios fácilmente con todos los privilegios
CREATE OR REPLACE PROCEDURE helem.create_power_user(
    p_username IN VARCHAR2,
    p_password IN VARCHAR2
) 
AS
BEGIN
    -- Crear el usuario
    EXECUTE IMMEDIATE 'CREATE USER ' || p_username || ' IDENTIFIED BY ' || p_password;
    
    -- Otorgar cuota ilimitada en el tablespace USERS
    EXECUTE IMMEDIATE 'ALTER USER ' || p_username || ' QUOTA UNLIMITED ON USERS';
    
    -- Otorgar roles básicos
    EXECUTE IMMEDIATE 'GRANT CONNECT, RESOURCE TO ' || p_username;
    
    -- Otorgar privilegios DBA (opcional - solo si realmente quieres que el nuevo usuario tenga estos privilegios)
    EXECUTE IMMEDIATE 'GRANT DBA TO ' || p_username;
    
    -- Otorgar privilegios para crear objetos
    EXECUTE IMMEDIATE 'GRANT CREATE ANY TABLE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT CREATE ANY VIEW TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT CREATE ANY PROCEDURE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT CREATE ANY TRIGGER TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT CREATE ANY SEQUENCE TO ' || p_username;
    
    -- Otorgar privilegios para manipular datos
    EXECUTE IMMEDIATE 'GRANT SELECT ANY TABLE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT INSERT ANY TABLE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT UPDATE ANY TABLE TO ' || p_username;
    EXECUTE IMMEDIATE 'GRANT DELETE ANY TABLE TO ' || p_username;
    
    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('Usuario ' || p_username || ' creado con éxito y con privilegios completos.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al crear el usuario: ' || SQLERRM);
        RAISE;
END;
/

-- Otorgar permiso de ejecución a PUBLIC para que cualquiera pueda usar este procedimiento
GRANT EXECUTE ON helem.create_power_user TO PUBLIC;

-- Ejemplo de uso (comentado para que no se ejecute automáticamente)
-- EXEC helem.create_power_user('nuevo_usuario', 'password123'); 