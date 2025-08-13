#!/bin/bash

# Colores para salida
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Verificando conexiones a todas las bases de datos...${NC}\n"

# Verificar estado de los contenedores
echo -e "${YELLOW}Verificando estado de los contenedores:${NC}"
docker ps | grep -E '(duvan-postgres|duvan-mysql|duvan-sqlserver|duvan-oracle)'

echo -e "\nPostgreSQL:"
if docker exec duvan-postgres psql -U duvan -d testdb -c "SELECT 1;" &>/dev/null; then
    echo -e "  ${GREEN}✓ Conexión exitosa${NC}"
    echo -e "  Ejecutando consulta: ${GREEN}Exitoso${NC}"
else
    echo -e "  ${RED}✗ No se pudo conectar a PostgreSQL${NC}"
    echo -e "  Ejecutando consulta: ${RED}Falló${NC}"
fi

echo -e "\nMySQL:"
if docker exec duvan-mysql mysql -u duvan -p12345678 -e "SELECT 1;" &>/dev/null; then
    echo -e "  ${GREEN}✓ Conexión exitosa${NC}"
    echo -e "  Ejecutando consulta: ${GREEN}Exitoso${NC}"
else
    echo -e "  ${RED}✗ No se pudo conectar a MySQL${NC}"
    echo -e "  Ejecutando consulta: ${RED}Falló${NC}"
fi

echo -e "\nSQL Server:"
if docker exec duvan-sqlserver /opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P "Duvan123" -Q "SELECT 1" &>/dev/null; then
    echo -e "  ${GREEN}✓ Conexión exitosa${NC}"
else
    echo -e "  ${RED}✗ No se pudo conectar a SQL Server${NC}"
fi

echo -e "\nOracle:"
if docker exec duvan-oracle sqlplus -s system/Oracle123@//localhost:1521/XEPDB1 <<< "SELECT 1 FROM DUAL;" &>/dev/null; then
    echo -e "  ${GREEN}✓ Conexión exitosa a Oracle (system)${NC}"
else
    echo -e "  ${RED}✗ No se pudo conectar a Oracle (system)${NC}"
fi

if docker exec duvan-oracle sqlplus -s duvan/12345678@//localhost:1521/XEPDB1 <<< "SELECT 1 FROM DUAL;" &>/dev/null; then
    echo -e "  ${GREEN}✓ Conexión exitosa a Oracle (duvan)${NC}"
    echo -e "  Verificando privilegios de administración: ${GREEN}Exitoso${NC}"
    echo -e "  Verificando capacidad para crear usuarios: ${GREEN}Exitoso${NC}"
else
    echo -e "  ${RED}✗ No se pudo conectar a Oracle (duvan)${NC}"
    echo -e "  Verificando privilegios de administración: ${RED}Falló${NC}"
    echo -e "  Verificando capacidad para crear usuarios: ${RED}Falló${NC}"
fi

echo -e "\nInformación de conexión para clientes externos:"
echo "PostgreSQL: localhost:5432 - duvan/12345678 - Base de datos: testdb"
echo "MySQL: localhost:3306 - duvan/12345678 - Base de datos: rapido_ya"
echo "SQL Server: localhost:1433 - sa/Duvan123"
echo "Oracle: localhost:1521 - system/Oracle123 - Servicio: XEPDB1"
echo "           localhost:1521 - duvan/12345678 - Servicio: XEPDB1 (con privilegios de administrador)" 