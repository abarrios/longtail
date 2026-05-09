#!/bin/bash

# Crear directorio de certificados
mkdir -p certs

# Generar certificado auto-firmado válido por 365 días
openssl req -x509 -newkey rsa:4096 -keyout certs/key.pem -out certs/cert.pem -days 365 -nodes \
  -subj "/C=ES/ST=State/L=City/O=Organization/CN=localhost"

# Establecer permisos correctos
chmod 644 certs/cert.pem
chmod 644 certs/key.pem

echo "✅ Certificados auto-firmados generados en ./certs/"
echo "   - cert.pem"
echo "   - key.pem"
