#!/bin/bash

echo "🚀 Instalando Docker..."

apt update -y
apt install -y docker.io docker-compose

systemctl enable docker
systemctl start docker

echo "📦 Criando estrutura..."

mkdir -p /opt/ia-whatsapp
cd /opt/ia-whatsapp

echo "🧱 Criando docker-compose..."

cat <<EOF > docker-compose.yml
version: "3.8"

services:
  n8n:
    image: n8nio/n8n:latest
    container_name: n8n
    ports:
      - "5678:5678"
    volumes:
      - ./n8n:/home/node/.n8n
    restart: always

  baserow:
    image: baserow/baserow:latest
    container_name: baserow
    ports:
      - "8081:80"
    volumes:
      - ./baserow:/baserow/data
    restart: always

  evolution:
    image: atendai/evolution-api:latest
    container_name: evolution
    ports:
      - "8080:8080"
    volumes:
      - ./evolution:/evolution/instances
    restart: always

EOF

echo "📂 Criando volumes locais..."
mkdir -p n8n baserow evolution

echo "⚙️ Subindo containers..."
docker-compose up -d

echo ""
echo "✅ INSTALAÇÃO CONCLUÍDA!"
echo ""
echo "Acesse:"
echo "n8n: http://SEU_IP:5678"
echo "Baserow: http://SEU_IP:8081"
echo "Evolution: http://SEU_IP:8080"