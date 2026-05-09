#!/bin/bash

set -e

echo "🚀 N8N Setup - Docker Compose"
echo "=============================="
echo ""

# Verificar si Docker está instalado
if ! command -v docker &> /dev/null; then
    echo "❌ Docker no está instalado"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "⚠️  docker-compose no está instalado, intentando usar 'docker compose'..."
fi

# Generar certificados
echo "📜 Generando certificados auto-firmados..."
mkdir -p certs

if [ -f "certs/cert.pem" ] && [ -f "certs/key.pem" ]; then
    echo "   ✅ Certificados ya existen"
else
    openssl req -x509 -newkey rsa:4096 -keyout certs/key.pem -out certs/cert.pem \
        -days 365 -nodes -subj "/C=ES/ST=State/L=City/O=Organization/CN=localhost"
    echo "   ✅ Certificados generados"
fi

echo ""
echo "🐳 Levantando contenedores..."

# Intentar con docker-compose primero, luego docker compose
if command -v docker-compose &> /dev/null; then
    docker-compose up -d
else
    docker compose up -d
fi

echo ""
echo "✅ ¡N8N está levantándose!"
echo ""
echo "📍 URL Local: https://localhost:5678"
echo ""
echo "Espera 10-15 segundos para que esté completamente listo..."
echo ""
echo "Para exponer a internet:"
echo "  • ngrok:        ngrok http 5678"
echo "  • Port Forward:  Configura en tu router"
echo ""
echo "Para ver logs:     docker-compose logs -f n8n"
echo "Para detener:      docker-compose down"
