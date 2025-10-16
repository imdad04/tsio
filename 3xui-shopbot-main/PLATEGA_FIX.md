# 🔧 Исправление ошибки Platega API

## ❌ Проблема
```
Platega API error 400: "The FailedUrl field is required."
```

## ✅ Решение

### 1. Исправлена аутентификация
- Используются правильные заголовки согласно [документации Platega](https://platega-io.gitbook.io/platega.io-api-dokumentaciya):
  - `X-MerchantId`: Ваш Merchant ID
  - `X-Secret`: Ваш API ключ

### 2. Добавлено обязательное поле `failedUrl`
- API Platega требует поле `failedUrl` в запросе
- Добавлена поддержка настройки `platega_failed_url` в веб-панели
- Если не указан, используется `return_url` или дефолтный URL

### 3. Исправлено извлечение URL
- Согласно документации, URL находится в поле `redirect`
- Обновлен порядок поиска: `redirect` → `url` → `payment_url`

## 🚀 Установка исправления

### 1. Остановить бота
```bash
sudo systemctl stop 3xui-shopbot
```

### 2. Обновить код
```bash
cd /opt/3xui-shopbot-main
git pull origin main
```

### 3. Установить зависимости
```bash
source venv/bin/activate
pip install -r requirements.txt
```

### 4. Настроить failed_url (опционально)
```bash
# Подключиться к БД
sqlite3 /opt/3xui-shopbot-main/database.db

# Установить failed_url (замените на ваш бот)
INSERT OR REPLACE INTO bot_settings (key, value) VALUES ('platega_failed_url', 'https://t.me/your_bot_username');

# Проверить настройки
SELECT key, value FROM bot_settings WHERE key LIKE 'platega%';
.quit
```

### 5. Перезапустить бота
```bash
sudo systemctl start 3xui-shopbot
sudo systemctl status 3xui-shopbot
```

## 🔧 Настройка через веб-панель

1. Откройте веб-панель: `http://YOUR_SERVER_IP:5000`
2. Перейдите в **Настройки**
3. Найдите секцию **Platega.io**
4. Заполните поля:
   - **Merchant ID**: Ваш Merchant ID
   - **Secret Key**: Ваш API ключ
   - **Return URL**: URL для возврата после успешной оплаты
   - **Failed URL**: URL для возврата при ошибке (опционально)
5. Нажмите **Сохранить**

## 📋 Проверка работы

1. Создайте тестовый платеж через бота
2. Проверьте логи:
   ```bash
sudo journalctl -u 3xui-shopbot -f
   ```
3. Ошибка `"The FailedUrl field is required"` больше не должна появляться

## 🔗 Полезные ссылки

- [Документация Platega API](https://platega-io.gitbook.io/platega.io-api-dokumentaciya)
- [Аутентификация запроса](https://platega-io.gitbook.io/platega.io-api-dokumentaciya)
- [Создание ссылки на оплату](https://platega-io.gitbook.io/platega.io-api-dokumentaciya/api-docs/editor)
- [Проверка статуса оплаты](https://platega-io.gitbook.io/platega.io-api-dokumentaciya/api-docs/images-and-media)
