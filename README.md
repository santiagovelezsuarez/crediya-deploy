# crediya-deploy
Docker environment deployment setup

Este repositorio contiene la configuración de Docker Compose para levantar todo el ecosistema de microservicios y bases de datos de CrediYa en un entorno local de desarrollo.

## Servicios incluidos

Postgres Auth (postgres-auth) → Base de datos para el microservicio de Autenticación.

Postgres Solicitudes (postgres-solicitudes) → Base de datos para el microservicio de Solicitudes.

DynamoDB Reportes (dynamodb-reportes) → Base de datos NoSQL local para el microservicio de Reportes.

Microservicio Autenticación (crediya-autenticacion)

Microservicio Solicitudes (crediya-solicitudes)

Microservicio Reportes (crediya-reportes)

Dozzle (dozzle) → Interfaz web para ver logs en tiempo real de los contenedores.

⚙️ Variables de entorno

Todas las credenciales y configuraciones se definen en el archivo .env en la raíz del proyecto. Ejemplo:

```
# Credenciales DB
DB_USER=santi
DB_PASSWORD=1926

# Bases de datos Postgres
DB_NAME_AUTH=crediya_autenticacion
DB_NAME_SOL=crediya_solicitudes

# AWS (para SQS / DynamoDB Local)
AWS_ACCESS_KEY_ID=local
AWS_SECRET_ACCESS_KEY=local
AWS_REGION=us-east-2

# DynamoDB Local endpoint
DYNAMODB_ENDPOINT=http://dynamodb-reportes:8000
```

## Levantar el entorno

``` bash
docker compose up -d --build

## Crear tablas en Dynamodb(Linux, mac, Git Bash)
./init-dynamodb.sh
```

## logs
``` bash
docker compose logs -f crediya-reportes
```

Otra alternativa es abrir Dozzle en el navegador:  http://localhost:8888

## Detener y limpiar
``` bash
(!Esto elimina todos los contenedores y volúmenes.!)
docker compose down -v
```
