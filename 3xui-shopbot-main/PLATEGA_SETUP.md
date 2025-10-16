# 🚀 Быстрая настройка Platega.io

## Шаг 1: Установка зависимостей
```bash
pip install httpx
```

## Шаг 2: Добавление настроек

### Вариант A: Через SQL скрипт
```bash
sqlite3 /app/project/users.db < platega_settings.sql
```

### Вариант B: Через веб-панель
1. Откройте панель: `https://ваш-домен.com:8443/login`
2. **Настройки → Платежи**
3. Добавьте следующие параметры:

```
platega_enabled = true
platega_merchant_id = ad4a884f-0958-4756-b77f-ffd600698169
platega_secret_key = CO2zjWKfiADihwSy4UVSsISMIkExJTxDdNEuSVeHpzsLKc2kNIfiDIWgXhbAloXyg4fVi2OnRUmQnHEmGpHpHiynQhzfA9K4hs4e
```

## Шаг 3: Настройка webhook в Platega.io
В личном кабинете Platega.io установите URL вебхука:
```
https://ваш-домен.com:8443/platega-webhook
```

## Шаг 4: Перезапуск
```bash
docker-compose restart
```

## Шаг 5: Проверка
1. Запустите бота
2. Выберите тариф
3. В способах оплаты должна появиться кнопка "💳 Platega.io (СБП/Карты)"

## ✅ Готово!

Теперь пользователи могут оплачивать через:
- 💳 СБП (Система быстрых платежей)
- 💳 Банковские карты МИР
- 💳 Международные карты

## 🔍 Проверка логов
```bash
docker-compose logs -f | grep Platega
```

## ⚠️ Если что-то не работает
1. Проверьте настройки в базе данных:
```sql
SELECT * FROM bot_settings WHERE key LIKE 'platega%';
```

2. Убедитесь, что `platega_enabled = true`

3. Проверьте логи бота на наличие ошибок

## 📋 Что было добавлено

### Новые файлы:
- ✅ `src/shop_bot/modules/platega_api.py` - API клиент
- ✅ `platega_settings.sql` - SQL настройки
- ✅ `PLATEGA_INTEGRATION.md` - Полная документация
- ✅ `PLATEGA_SETUP.md` - Быстрая настройка (этот файл)

### Обновленные файлы:
- ✅ `src/shop_bot/bot/handlers.py` - обработчики платежей
- ✅ `src/shop_bot/bot/keyboards.py` - кнопки оплаты
- ✅ `src/shop_bot/webhook_server/app.py` - webhook
- ✅ `src/shop_bot/bot_controller.py` - инициализация
- ✅ `pyproject.toml` - зависимости

## 🎉 Успехов!

