# PowerShell скрипт для применения всех исправлений
Write-Host "🔧 Применяю исправления..." -ForegroundColor Green

# 1. Применяем исправления базы данных
Write-Host "📊 Исправляю структуру базы данных..." -ForegroundColor Yellow
docker exec -i 3xui-shopbot sqlite3 /app/project/database.db < fix_database_schema.sql

# 2. Перезапускаем бота
Write-Host "🔄 Перезапускаю бота..." -ForegroundColor Yellow
docker-compose restart

# 3. Проверяем статус
Write-Host "✅ Проверяю статус..." -ForegroundColor Yellow
Start-Sleep -Seconds 5
docker-compose ps

Write-Host "🎉 Исправления применены!" -ForegroundColor Green
Write-Host "📋 Проверьте логи: docker-compose logs -f" -ForegroundColor Cyan
