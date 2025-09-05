#!/bin/bash
set -e

APP_NAME="n8n-caddy"
ENV_FILE=".env"
BACKUP_DIR="./backups"

function check_env() {
  if [ ! -f "$ENV_FILE" ]; then
    echo "❌ Arquivo $ENV_FILE não encontrado."
    echo "👉 Crie a partir do exemplo:"
    echo "   cp .env.example .env"
    exit 1
  fi
}

function up() {
  check_env
  echo "🚀 Subindo aplicação ($APP_NAME)..."
  docker compose up -d
}

function restart() {
  echo "🔄 Reiniciando aplicação ($APP_NAME)..."
  docker compose restart
}

function down() {
  echo "🛑 Desligando aplicação ($APP_NAME)..."
  docker compose down
}

function logs() {
  echo "📜 Logs da aplicação ($APP_NAME)..."
  docker compose logs -f
}

function status() {
  echo "ℹ️ Status dos containers ($APP_NAME)..."
  docker compose ps
}

function backup() {
  check_env
  TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
  mkdir -p "$BACKUP_DIR"
  echo "💾 Criando backup do volume n8n_data..."
  docker run --rm \
    -v n8n_data:/data \
    -v "$(pwd)/$BACKUP_DIR:/backup" \
    alpine tar czf /backup/n8n_data_$TIMESTAMP.tar.gz -C /data .
  echo "✅ Backup salvo em $BACKUP_DIR/n8n_data_$TIMESTAMP.tar.gz"
}

function update() {
  check_env
  echo "⬇️ Atualizando imagens e subindo aplicação..."
  docker compose pull
  docker compose up -d
  echo "✅ Atualização concluída!"
}

case "$1" in
  up) up ;;
  restart) restart ;;
  down) down ;;
  logs) logs ;;
  status) status ;;
  backup) backup ;;
  update) update ;;
  *)
    echo "Uso: $0 {up|restart|down|logs|status|backup|update}"
    exit 1
    ;;
esac

exit 0
