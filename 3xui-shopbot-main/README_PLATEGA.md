# 💳 Platega.io Integration

## 🎯 Что это?

Добавлена полная интеграция платежной системы **Platega.io** в Telegram бот для продажи VPN ключей.

## ✨ Возможности

- ✅ **СБП (Система быстрых платежей)** - мгновенные переводы
- ✅ **QR-коды** для оплаты
- ✅ **Банковские карты МИР** 
- ✅ **Международные карты**
- ✅ **Покупка VPN ключей**
- ✅ **Пополнение баланса**
- ✅ **Промокоды**
- ✅ **Реферальная система**

## 📦 Установка

### Быстрый старт (3 команды):
```bash
# 1. Установить зависимости
pip install httpx

# 2. Добавить настройки
sqlite3 /app/project/users.db < platega_settings.sql

# 3. Перезапустить
docker-compose restart
```

### Подробная инструкция:
Смотрите [PLATEGA_SETUP.md](PLATEGA_SETUP.md)

## 🔑 Настройки

| Параметр | Значение |
|----------|----------|
| **platega_enabled** | `true` |
| **platega_merchant_id** | `ad4a884f-0958-4756-b77f-ffd600698169` |
| **platega_secret_key** | `CO2zjWKfiADihwSy4UVSsISMIkExJTxDdNEuSVeHpzsLKc2kNIfiDIWgXhbAloXyg4fVi2OnRUmQnHEmGpHpHiynQhzfA9K4hs4e` |

## 🌐 Webhook

Настройте в личном кабинете Platega.io:
```
https://ваш-домен.com:8443/platega-webhook
```

## 📁 Структура

```
3xui-shopbot-main/
├── src/shop_bot/modules/
│   └── platega_api.py          # ⭐ API клиент Platega
├── platega_settings.sql        # ⭐ SQL настройки
├── PLATEGA_INTEGRATION.md      # ⭐ Полная документация
├── PLATEGA_SETUP.md           # ⭐ Быстрая настройка
└── README_PLATEGA.md          # ⭐ Этот файл
```

## 🎨 Как это выглядит

### В боте появится кнопка:
```
💳 Platega.io (СБП/Карты)
```

### При пополнении баланса:
```
💳 Platega.io (СБП/Карты)
```

## 🔧 Технические детали

### API:
- **URL**: `https://app.platega.io`
- **Метод авторизации**: Headers (`X-MerchantId`, `X-Secret`)
- **Формат**: JSON
- **Валюта**: RUB

### Webhook:
- **Метод**: POST
- **Статусы**: `success`, `failed`, `pending`
- **Безопасность**: Проверка подписи

### Зависимости:
- `httpx>=0.27.0` - для HTTP запросов к API

## 📚 Документация

1. **[PLATEGA_SETUP.md](PLATEGA_SETUP.md)** - Быстрая настройка за 5 минут
2. **[PLATEGA_INTEGRATION.md](PLATEGA_INTEGRATION.md)** - Полная техническая документация
3. **[platega_settings.sql](platega_settings.sql)** - SQL скрипт для настройки

## 🎯 Поддерживаемые платежные системы

После интеграции в боте доступны:

| Система | Тип | Статус |
|---------|-----|--------|
| YooKassa | Карты, СБП | ✅ |
| CryptoBot | Крипто | ✅ |
| Heleket | Крипто | ✅ |
| **Platega.io** | **СБП, Карты** | **✅ NEW!** |
| TON Connect | TON | ✅ |
| Telegram Stars | Stars | ✅ |
| YooMoney | Кошелек | ✅ |

## ✅ Тестирование

### 1. Проверка настроек:
```sql
SELECT * FROM bot_settings WHERE key LIKE 'platega%';
```

### 2. Проверка логов:
```bash
docker-compose logs -f | grep Platega
```

### 3. Тест платежа:
1. Запустите бота
2. Выберите любой тариф
3. Нажмите "💳 Platega.io (СБП/Карты)"
4. Оплатите тестовую сумму

## 🐛 Troubleshooting

### Кнопка Platega не появляется?
1. Проверьте `platega_enabled = true`
2. Убедитесь что заполнены `platega_merchant_id` и `platega_secret_key`
3. Перезапустите бота

### Webhook не работает?
1. Проверьте URL вебхука в Platega.io
2. Убедитесь что домен доступен извне
3. Проверьте логи: `docker-compose logs -f`

### Платеж не обрабатывается?
1. Проверьте статус в личном кабинете Platega
2. Проверьте таблицу `pending_transactions` в БД
3. Посмотрите логи вебхука

## 📞 Поддержка

- 📖 [Документация Platega.io](https://platega-io.gitbook.io/platega.io-api-dokumentaciya)
- 💬 [Telegram Support](https://t.me/platega_support) (если есть)

## 🎉 Готово к работе!

Интеграция завершена и готова к использованию. Пользователи теперь могут оплачивать покупки и пополнять баланс через **Platega.io**!

---

**Версия**: 1.0.0  
**Дата**: 2025-10-15  
**Автор**: AI Assistant  
**Лицензия**: MIT

