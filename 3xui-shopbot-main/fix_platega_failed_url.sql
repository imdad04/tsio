-- Исправление ошибки Platega API - добавление failed_url
-- Этот скрипт добавляет поддержку failed_url для Platega.io

-- Добавляем failed_url (замените на ваш бот)
INSERT OR REPLACE INTO bot_settings (key, value) VALUES ('platega_failed_url', 'https://t.me/your_bot_username');

-- Проверяем настройки Platega
SELECT key, value FROM bot_settings WHERE key LIKE 'platega%';
