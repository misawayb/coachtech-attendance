#!/bin/bash
set -e
cd /home/ubuntu/apps/attendance
if ! grep -q '^DEMO_RESET=true' src/.env; then
    echo "$(date) リセットしなかった"
    exit 0
fi
echo "$(date) リセットを始めた"
docker compose -f docker-compose.prod.yml exec -T php php artisan migrate:fresh --seed --force
echo "$(date) リセットが終わった"