# N8N Docker Compose con SSL Auto-Firmado

Servidor local de N8N con certificados auto-firmados y opciones para exponer a internet.

## 🚀 Instalación y Ejecución

### 1. Generar certificados auto-firmados

```bash
chmod +x generate-certs.sh
./generate-certs.sh
```

Esto crea el directorio `./certs/` con:
- `cert.pem` - Certificado público
- `key.pem` - Clave privada

### 2. Levantar N8N

```bash
docker-compose up -d
```

N8N estará disponible en: **https://localhost:5678**

### 3. Detener N8N

```bash
docker-compose down
```

---

## 🌐 Opciones para Exponer a Internet

### Opción 1: Port Forwarding (Router)

Si tienes acceso a tu router:

1. Ve a la configuración del router (usualmente 192.168.1.1)
2. Ve a **Port Forwarding**
3. Configura:
   - **Puerto Externo**: 5678 (o el que quieras)
   - **Puerto Interno**: 5678
   - **IP Interna**: IP local de tu máquina (ej: 192.168.1.100)

4. Obtén tu IP pública: https://www.whatismyipaddress.com/

5. Accede desde internet: `https://TU_IP_PUBLICA:5678`

⚠️ **Nota**: Verás una advertencia de certificado auto-firmado. Es normal.

---

### Opción 2: ngrok (Recomendado para pruebas)

ngrok crea un túnel seguro a tu servidor local sin necesidad de configurar router.

#### 2.1. Instalar ngrok

**Linux/Mac:**
```bash
brew install ngrok
```

**Windows:**
```bash
choco install ngrok
```

O descargarlo de: https://ngrok.com/download

#### 2.2. Configurar ngrok

1. Regístrate en https://ngrok.com (gratis)
2. Obtén tu **auth token** en el dashboard
3. Autentica ngrok:

```bash
ngrok config add-authtoken TU_TOKEN_AQUI
```

#### 2.3. Exponer N8N con ngrok

```bash
ngrok http 5678
```

Verás algo como:
```
Session Status                online
Account                       user@example.com
Version                       3.x.x
Region                        us
Forwarding                    https://abc123.ngrok.io -> http://localhost:5678
```

✅ N8N estará disponible en: **https://abc123.ngrok.io**

#### 2.4. Script automático (opcional)

Crea `expose-ngrok.sh`:

```bash
#!/bin/bash
echo "Iniciando ngrok..."
ngrok http --domain=YOUR_STATIC_DOMAIN 5678
```

---

## 📊 Verificar Estado

```bash
# Ver logs
docker-compose logs -f n8n

# Verificar salud del contenedor
docker-compose ps
```

---

## 🔒 Sobre los Certificados Auto-Firmados

- **Válidos por**: 365 días
- **Ubicación**: `./certs/`
- **Para renovar**: Ejecuta `generate-certs.sh` nuevamente

Los navegadores mostrarán advertencia de seguridad. Haz clic en "Continuar" o "Avanzado".

---

## 🛠️ Configuración Personalizada

Edita `docker-compose.yml` para modificar:

```yaml
environment:
  - N8N_HOST=localhost          # Cambiar hostname
  - N8N_PORT=5678               # Cambiar puerto
  - N8N_SECURE_COOKIE=true      # HTTPS obligatorio
  - WEBHOOK_URL=https://...     # URL para webhooks
```

---

## 📁 Persistencia de Datos

- **Volumen**: `n8n_data` - Almacena workflows, credenciales y configuración
- **Ubicación del host**: Manejado por Docker (ver con `docker inspect`)
- **Para backup**: 

```bash
docker-compose exec n8n tar czf - /home/node/.n8n > n8n_backup.tar.gz
```

---

## ❓ Solución de Problemas

### "Connection refused"
```bash
# Espera a que N8N esté listo
docker-compose logs n8n | grep "started"
```

### Certificado rechazado en ngrok
- ngrok usa HTTPS automáticamente. Es normal que haya advertencia.
- Los navegadores modernos permitirán continuar.

### Puerto 5678 ya en uso
Modifica en `docker-compose.yml`:
```yaml
ports:
  - "5679:5678"  # Cambiar puerto externo
```

---

## 🔗 Enlaces Útiles

- N8N Docs: https://docs.n8n.io/
- ngrok Docs: https://ngrok.com/docs
- Docker Compose: https://docs.docker.com/compose/
