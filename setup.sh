#!/bin/bash

# Colores para salida
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Configurando entorno de bases de datos...${NC}\n"

# Verificar que Docker esté instalado
if ! command -v docker &> /dev/null; then
    echo -e "${RED}Docker no está instalado. Instalando Docker...${NC}"
    # Instalación automática de Docker para Ubuntu
    sudo apt-get update
    sudo apt-get install -y \
        ca-certificates \
        curl \
        gnupg \
        lsb-release
    sudo mkdir -p /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
    echo \
      "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
      $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
    sudo apt-get update
    sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
    sudo usermod -aG docker $USER
    echo -e "${GREEN}Docker instalado correctamente. Por favor, cierra y vuelve a abrir la terminal para aplicar los cambios.${NC}"
    exit 0
fi

# Verificar que Docker Compose esté instalado
if ! command -v docker-compose &> /dev/null; then
    echo -e "${RED}Docker Compose no está instalado. Instalando Docker Compose...${NC}"
    sudo apt-get update
    sudo apt-get install -y docker-compose
    echo -e "${GREEN}Docker Compose instalado correctamente. Por favor, cierra y vuelve a abrir la terminal para aplicar los cambios.${NC}"
    exit 0
fi

echo -e "${GREEN}Docker y Docker Compose están instalados correctamente.${NC}"

# Detener y eliminar contenedores existentes (si existen)
echo -e "\n${YELLOW}Deteniendo y eliminando contenedores existentes si existen...${NC}"
docker-compose down 2>/dev/null

# Eliminar volúmenes existentes
echo -e "\n${YELLOW}Eliminando volúmenes existentes...${NC}"
docker volume rm base_de_datos_postgres_data base_de_datos_mysql_data base_de_datos_sqlserver_data base_de_datos_oracle_data 2>/dev/null || true

# Iniciar los contenedores
echo -e "\n${YELLOW}Iniciando los contenedores...${NC}"
docker-compose up -d

# Esperar a que los contenedores estén listos
echo -e "\n${YELLOW}Esperando a que los contenedores estén listos...${NC}"
echo "Este proceso puede tardar varios minutos (especialmente para Oracle)."
echo "Por favor, espera..."

# Contador para mostrar progreso
counter=0
while [ $counter -lt 60 ]; do
    counter=$((counter+1))
    echo -n "."
    sleep 1
done
echo ""

# Verificar el estado de los contenedores
echo -e "\n${YELLOW}Verificando el estado de los contenedores:${NC}"
docker ps | grep -E '(postgres|mysql|sqlserver|oracle-xe)'

# Establecer contraseña para Oracle (por si acaso)
echo -e "\n${YELLOW}Configurando contraseña de Oracle...${NC}"
docker exec duvan-oracle resetPassword Oracle123 || true

# Crear usuario duvan en Oracle si no existe
echo -e "\n${YELLOW}Creando usuario duvan en Oracle...${NC}"
docker exec duvan-oracle createAppUser duvan 12345678 XEPDB1 || true

echo -e "\n${GREEN}¡Configuración completada!${NC}"
echo -e "Puedes verificar las conexiones ejecutando: ./test-connections.sh"
echo -e "Para información sobre cómo conectarte a las bases de datos, consulta el archivo README.md"