#!/bin/bash

echo "Creando tabla reportes en DynamoDB local..."

aws dynamodb create-table \
  --table-name reportes \
  --attribute-definitions AttributeName=id,AttributeType=S \
  --key-schema AttributeName=id,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST \
  --endpoint-url http://localhost:8000 \
  --region us-east-2 \
|| echo "La tabla ya existe, omitiendo creación."

echo "Insertando seed inicial..."

aws dynamodb put-item \
  --table-name reportes \
  --item '{
    "id": {"S": "reportesGlobales"},
    "cantidadPrestamosAprobados": {"N": "0"},
    "montoTotalPrestamosAprobados": {"N": "0"}
  }' \
  --endpoint-url http://localhost:8000 \
  --region us-east-2 \
|| echo "Error insertando seed inicial"
