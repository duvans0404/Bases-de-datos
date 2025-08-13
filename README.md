# Configuración de Entorno de Bases de Datos

Este proyecto configura automáticamente un entorno de desarrollo con múltiples motores de bases de datos usando Docker.

## Requisitos Previos

- Sistema operativo Linux (Ubuntu recomendado)
- Acceso a internet
- Permisos de sudo

## Pasos de Instalación

### 1. Clonar el Repositorio
```bash
git clone <url-del-repositorio>
cd basededatos
```

### 2. Dar Permisos de Ejecución
```bash
chmod +x setup.sh<<<<
```

### 3. Ejecutar el Script de Configuración
```bash
./setup.sh
```

El script realizará automáticamente:
- Verificación e instalación de Docker (si no está instalado)
- Verificación e instalación de Docker Compose (si no está instalado)
- Eliminación de contenedores y volúmenes existentes (si existen)
- Configuración de los contenedores de bases de datos
- Creación de usuarios y permisos necesarios

**Nota:** El script eliminará automáticamente los volúmenes existentes para asegurar una instalación limpia. Si tienes datos importantes, asegúrate de hacer una copia de seguridad antes de ejecutar el script.

## Bases de Datos Configuradas

### MySQL
- **Contenedor:** duvan-mysql
- **Puerto:** 3306
- **Usuario:** duvan
- **Contraseña:** 12345678
- **Acceso:** 
  ```bash
  docker exec -it duvan-mysql mysql -u duvan -p12345678
  ```

### PostgreSQL
- **Contenedor:** duvan-postgres
- **Puerto:** 5432
- **Usuario:** helem
- **Contraseña:** 12345678
- **Base de datos:** testdb
- **Acceso:**
  ```bash
  docker exec -it duvan-postgres psql -U helem -d testdb
  ```

### SQL Server
- **Contenedor:** duvan-sqlserver
- **Puerto:** 1433
- **Usuario:** sa
- **Contraseña:** Duvan123
- **Acceso:**
  ```bash
  docker exec -it duvan-sqlserver /opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P "Duvan123"
  ```

### Oracle
- **Contenedor:** duvan-oracle
- **Puerto:** 1521
- **Usuario:** duvan
- **Contraseña:** 12345678
- **Base de datos:** XEPDB1
- **Acceso:**
  ```bash
  docker exec -it duvan-oracle sqlplus duvan/12345678@//localhost:1521/XEPDB1
  ```

## Comandos Útiles

### Verificar Estado de los Contenedores
```bash
docker ps
```

### Detener los Contenedores
```bash
docker-compose down
```

### Iniciar los Contenedores
```bash
docker-compose up -d
```

### Ver Logs de un Contenedor
```bash
docker logs duvan-mysql    # Para MySQL
docker logs duvan-postgres # Para PostgreSQL
docker logs duvan-sqlserver # Para SQL Server
docker logs duvan-oracle   # Para Oracle
```

## Solución de Problemas

### Si los Contenedores No Inician
1. Verifica que Docker esté corriendo:
   ```bash
   systemctl status docker
   ```
2. Si no está corriendo:
   ```bash
   sudo systemctl start docker
   ```

### Si Hay Conflictos de Nombres
```bash
docker rm -f duvan-mysql duvan-postgres duvan-sqlserver duvan-oracle
```

### Si Necesitas Reiniciar Todo
```bash
docker-compose down
docker volume rm base_de_datos_mysql_data base_de_datos_postgres_data base_de_datos_sqlserver_data base_de_datos_oracle_data
./setup.sh
```

## Notas Importantes

- Los datos se almacenan en volúmenes Docker para persistencia
- Los contenedores se reinician automáticamente a menos que se detengan manualmente
- Las contraseñas están configuradas para desarrollo, cámbialas en producción
- Los puertos están expuestos localmente, asegúrate de que no haya conflictos

## Soporte

Si encuentras algún problema:
1. Verifica los logs del contenedor específico
2. Asegúrate de que los puertos no estén en uso
3. Verifica que Docker tenga suficientes recursos asignados

## Comprimir el Proyecto

Para comprimir todo el proyecto en un archivo ZIP (por ejemplo, para enviarlo o respaldarlo), ejecuta:

```bash
cd ..
zip -r basededatos.zip basededatos
```

Esto generará el archivo `basededatos.zip` con todo el contenido del proyecto.
