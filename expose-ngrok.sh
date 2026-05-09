#!/bin/bash

echo "🌐 N8N Expose con ngrok"
echo "======================="
echo ""

# Verificar si ngrok está instalado
if ! command -v ngrok &> /dev/null; then
    echo "❌ ngrok no está instalado"
    echo ""
    echo "Instálalo:"
    echo "  macOS:   brew install ngrok"
    echo "  Linux:   wget https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-linux-amd64.zip && unzip ngrok-v3-stable-linux-amd64.zip"
    echo "  Windows: choco install ngrok"
    echo ""
    echo "O descárgalo de: https://ngrok.com/download"
    exit 1
fi

# Verificar autenticación
if ! ngrok config check &> /dev/null; then
    echo "⚠️  ngrok no está autenticado"
    echo ""
    echo "Pasos:"
    echo "  1. Regístrate en https://ngrok.com"
    echo "  2. Obtén tu auth token del dashboard"
    echo "  3. Ejecuta: ngrok config add-authtoken TU_TOKEN"
    echo ""
    exit 1
fi

echo "Iniciando ngrok..."
echo ""
echo "Esto expondrá N8N en internet:"
echo "  Puerto local:  5678"
echo ""

# Ejecutar ngrok
ngrok http 5678

echo ""
echo "💡 Tip: Copia la URL https://xxxxx.ngrok.io y úsala como WEBHOOK_URL en N8N"
