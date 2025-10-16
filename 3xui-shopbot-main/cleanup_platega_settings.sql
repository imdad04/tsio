-- Очистка старых настроек Platega.io
-- Удаляем platega_enabled и оставляем только данные для автовключения

-- Удаляем старую настройку platega_enabled
DELETE FROM bot_settings WHERE key = 'platega_enabled';

-- Проверяем что осталось
SELECT key, value FROM bot_settings WHERE key LIKE 'platega%';
