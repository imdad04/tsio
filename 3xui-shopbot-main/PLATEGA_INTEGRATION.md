# 🚀 Интеграция Platega.io

## ✅ Что добавлено

### 📁 Платежная система Platega.io
- ✅ **Базовый URL**: `https://app.platega.io`
- ✅ **Заголовки**: `X-MerchantId` и `X-Secret`
- ✅ **Методы оплаты**: 
  - 2 - СБП/QR (основной метод)
  - 10 - Карточный 2DS (карты МИР)
  - 12 - Международный эквайринг
- ✅ **Валюта**: RUB (рубли)

### 🔧 Функциональность
- ✅ **Покупка VPN ключей** через Platega.io
- ✅ **Пополнение баланса** через Platega.io
- ✅ **Webhook уведомления** о статусе платежей
- ✅ **Проверка статуса платежей**
- ✅ **Применение промокодов**
- ✅ **Реферальные награды**

## 📋 Официальная документация Platega.io

### 🔗 Ссылки
- **Создание платежа**: https://platega-io.gitbook.io/platega.io-api-dokumentaciya/api-docs/editor
- **Проверка статуса**: https://platega-io.gitbook.io/platega.io-api-dokumentaciya/api-docs/images-and-media
- **Аутентификация**: https://platega-io.gitbook.io/platega.io-api-dokumentaciya

### 📝 Методы оплаты
- **2** - СБП / QR (НСПК)
- **10** - Карточный 2DS (карты МИР)
- **12** - Международный эквайринг

### 🔑 Ваши API данные
- **Merchant ID**: `ad4a884f-0958-4756-b77f-ffd600698169`
- **API Key**: `CO2zjWKfiADihwSy4UVSsISMIkExJTxDdNEuSVeHpzsLKc2kNIfiDIWgXhbAloXyg4fVi2OnRUmQnHEmGpHpHiynQhzfA9K4hs4e`

## 🐧 Установка

### 1. Обновление зависимостей
```bash
cd /path/to/3xui-shopbot-main
pip install -e .
```

### 2. Добавление настроек в базу данных
Выполните SQL-скрипт для добавления настроек Platega:
```bash
sqlite3 /app/project/users.db < platega_settings.sql
```

Или вручную через веб-панель:
1. Откройте: `https://ваш-домен.com:8443/login`
2. Перейдите в **Настройки → Платежи**
3. Заполните **Platega.io**:
   - **Включить Platega**: `true`
   - **Merchant ID**: `ad4a884f-0958-4756-b77f-ffd600698169`
   - **Secret Key**: `CO2zjWKfiADihwSy4UVSsISMIkExJTxDdNEuSVeHpzsLKc2kNIfiDIWgXhbAloXyg4fVi2OnRUmQnHEmGpHpHiynQhzfA9K4hs4e`

### 3. Настройка webhook в Platega.io
В личном кабинете Platega.io укажите URL для webhook уведомлений:
```
https://ваш-домен.com:8443/platega-webhook
```

### 4. Перезапуск бота
После добавления настроек перезапустите бота:
```bash
docker-compose restart
```

## 🎯 Возможности

### 💳 Платежи Platega.io
- ✅ СБП (Система быстрых платежей)
- ✅ QR-коды
- ✅ Банковские карты МИР
- ✅ Международные карты
- ✅ Валюта: RUB (рубли)

### 🔄 Обработка
- ✅ Создание платежей через официальный API
- ✅ Webhook уведомления о статусе
- ✅ Проверка статуса платежей
- ✅ Применение промокодов
- ✅ Реферальные награды
- ✅ Пополнение баланса

## 📁 Файлы проекта

### Добавленные файлы:
- `src/shop_bot/modules/platega_api.py` - API клиент Platega.io
- `platega_settings.sql` - SQL-скрипт с настройками
- `PLATEGA_INTEGRATION.md` - Документация

### Измененные файлы:
- `src/shop_bot/bot/handlers.py` - Обработчики платежей Platega
- `src/shop_bot/bot/keyboards.py` - Кнопки оплаты Platega
- `src/shop_bot/webhook_server/app.py` - Webhook обработчик
- `src/shop_bot/bot_controller.py` - Инициализация метода оплаты
- `pyproject.toml` - Добавлена зависимость httpx

## 🔧 Техническая информация

### API Endpoints
- **Создание платежа**: `POST https://app.platega.io/transaction/process`
- **Статус платежа**: `GET https://app.platega.io/transaction/{transaction_id}`
- **Методы оплаты**: `GET https://app.platega.io/payment-methods`

### Webhook
- **URL**: `https://ваш-домен.com:8443/platega-webhook`
- **Метод**: POST
- **Формат**: JSON
- **Статусы**: 
  - `success` / `paid` - успешная оплата
  - `failed` - ошибка оплаты
  - `pending` - ожидание оплаты

### Структура метаданных
```json
{
  "payment_id": "uuid",
  "user_id": 123456789,
  "months": 1,
  "price": 300.00,
  "action": "new_key",
  "key_id": null,
  "host_name": "main_server",
  "plan_id": 1,
  "customer_email": "user@example.com",
  "payment_method": "Platega",
  "promo_code": "SALE10",
  "promo_discount_percent": 10,
  "promo_discount_amount": null
}
```

## 🚀 Готово!

Теперь ваш бот поддерживает платежную систему **Platega.io** с полной интеграцией! 🎉

### Доступные платежные системы:
- ✅ YooKassa - банковские карты и СБП
- ✅ CryptoBot - криптовалюта
- ✅ Heleket - криптовалюта
- ✅ **Platega.io** - СБП и карты (НОВОЕ!)
- ✅ TON Connect - TON кошелек
- ✅ Telegram Stars - звезды Telegram
- ✅ YooMoney - кошелек ЮMoney

## 📞 Поддержка

Если возникли проблемы с интеграцией:
1. Проверьте логи: `docker-compose logs -f`
2. Убедитесь, что webhook настроен правильно в Platega.io
3. Проверьте, что настройки `platega_merchant_id` и `platega_secret_key` указаны верно
4. Убедитесь, что `platega_enabled` установлен в `true`

## 🔒 Безопасность

- API ключи хранятся в базе данных SQLite
- Webhook проверяет подлинность запросов (при наличии подписи)
- Все платежи логируются
- Используется HTTPS для всех API запросов

