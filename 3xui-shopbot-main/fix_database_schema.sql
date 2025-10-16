-- Исправление структуры базы данных для X-UI
-- Добавляет недостающую колонку xui_client_uuid

-- Добавляем колонку xui_client_uuid в таблицу vpn_keys
ALTER TABLE vpn_keys ADD COLUMN xui_client_uuid TEXT;

-- Проверяем структуру таблицы
.schema vpn_keys

-- Выводим информацию о таблице
PRAGMA table_info(vpn_keys);
