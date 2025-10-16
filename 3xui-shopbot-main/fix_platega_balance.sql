-- Исправление баланса для существующего платежа Platega
-- Этот скрипт поможет пополнить баланс для платежа, который уже был подтвержден

-- Проверяем pending транзакции
SELECT * FROM pending_transactions WHERE payment_method = 'Platega';

-- Если есть pending транзакция с order_id=578c3489-5722-40ce-b2cd-b9deaaabd65c
-- можно вручную завершить её:

-- 1. Получаем данные pending транзакции
SELECT * FROM pending_transactions WHERE payment_id = '578c3489-5722-40ce-b2cd-b9deaaabd65c';

-- 2. Если транзакция есть, завершаем её вручную
-- (замените 6359865047 на ваш user_id)
-- UPDATE pending_transactions 
-- SET status = 'completed' 
-- WHERE payment_id = '578c3489-5722-40ce-b2cd-b9deaaabd65c';

-- 3. Добавляем к балансу пользователя
-- UPDATE users 
-- SET balance = balance + 15.0 
-- WHERE user_id = 6359865047;

-- Проверяем баланс
SELECT user_id, balance FROM users WHERE user_id = 6359865047;
