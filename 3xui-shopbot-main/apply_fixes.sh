#!/bin/bash

# Скрипт для применения всех исправлений
echo "🔧 Применяю исправления..."

# 1. Применяем исправления базы данных
echo "📊 Исправляю структуру базы данных..."
docker exec -i 3xui-shopbot sqlite3 /app/project/database.db < fix_database_schema.sql

# 2. Перезапускаем бота
echo "🔄 Перезапускаю бота..."
docker-compose restart

# 3. Проверяем статус
echo "✅ Проверяю статус..."
sleep 5
docker-compose ps

echo "🎉 Исправления применены!"
echo "📋 Проверьте логи: docker-compose logs -f"
