-- Asegurarse de estar en la PDB correcta
ALTER SESSION SET CONTAINER = XEPDB1;

-- Otorgar roles privilegiados al usuario helem
GRANT CONNECT, RESOURCE, DBA TO helem;

-- Habilitar al usuario para crear objetos en su propio esquema
ALTER USER helem QUOTA UNLIMITED ON USERS;

-- Otorgar privilegios para crear cualquier objeto
GRANT CREATE ANY TABLE TO helem;
GRANT CREATE ANY VIEW TO helem;
GRANT CREATE ANY PROCEDURE TO helem;
GRANT CREATE ANY TRIGGER TO helem;
GRANT CREATE ANY SEQUENCE TO helem;
GRANT CREATE ANY INDEX TO helem;

-- Otorgar privilegios para manipular datos en cualquier esquema
GRANT SELECT ANY TABLE TO helem;
GRANT INSERT ANY TABLE TO helem;
GRANT UPDATE ANY TABLE TO helem;
GRANT DELETE ANY TABLE TO helem;
GRANT EXECUTE ANY PROCEDURE TO helem;
GRANT SELECT ANY SEQUENCE TO helem;

-- Privilegios para administrar usuarios
GRANT CREATE USER TO helem;
GRANT ALTER USER TO helem;
GRANT DROP USER TO helem;

-- Privilegios para administrar roles y privilegios
GRANT CREATE ROLE TO helem;
GRANT DROP ANY ROLE TO helem;
GRANT GRANT ANY ROLE TO helem;
GRANT GRANT ANY PRIVILEGE TO helem;

-- Privilegios para administrar tablespaces
GRANT CREATE TABLESPACE TO helem;
GRANT ALTER TABLESPACE TO helem;
GRANT MANAGE TABLESPACE TO helem;

-- Privilegios para administrar la base de datos
GRANT SYSDBA TO helem;
GRANT SYSOPER TO helem;

-- Privilegios para importar/exportar datos
GRANT IMP_FULL_DATABASE TO helem;
GRANT EXP_FULL_DATABASE TO helem;

COMMIT; 