#!/bin/bash

# Este script se ejecutará cuando el contenedor de Oracle inicie
echo "Ejecutando scripts de inicialización para Oracle..."

# Esperar a que Oracle esté completamente iniciado
sleep 60

# Mostrar mensaje
echo "Configurando privilegios avanzados para el usuario helem..."

# Los scripts SQL en el directorio se ejecutarán automáticamente
# Este script solo está aquí para asegurarse de que todo arranque correctamente y para dejar un log

echo "El usuario helem debería tener ahora todos los privilegios, incluyendo la capacidad de crear nuevos usuarios."
echo "Puede conectarse como: helem/12345678@//localhost:1521/XEPDB1"
echo "También puede conectarse como: system/Oracle123@//localhost:1521/XEPDB1"

# Verificar que el usuario helem exista
sqlplus -s system/Oracle123@//localhost:1521/XEPDB1 << EOF
SET PAGESIZE 0 FEEDBACK OFF VERIFY OFF HEADING OFF ECHO OFF
SELECT 'El usuario helem existe y tiene configuración correcta.' 
FROM dba_users 
WHERE username = 'HELEM';
EXIT;
EOF 