-- Настройка Platega.io
-- Этот скрипт добавляет настройки Platega (автоматическое включение)

-- Добавляем return_url (замените на ваш бот)
INSERT OR REPLACE INTO bot_settings (key, value) VALUES ('platega_return_url', 'https://t.me/your_bot_username');

-- Удаляем старую настройку platega_enabled (больше не нужна)
DELETE FROM bot_settings WHERE key = 'platega_enabled';

-- Проверяем настройки
SELECT key, value FROM bot_settings WHERE key LIKE 'platega%';
