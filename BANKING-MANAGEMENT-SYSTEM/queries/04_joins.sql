-- Banking Management System (Банк басқару жүйесі)
-- Файл: 04_joins.sql
-- Тақырып: Кестелерді біріктіру (INNER, LEFT, RIGHT, FULL JOIN)

-- 1. INNER JOIN: Клиенттер мен олардың шоттары
select c.first_name, c.last_name, a.iban, a.balance
from clients c
inner join accounts a on c.client_id = a.client_id;

-- 2. LEFT JOIN: Барлық клиенттер және олардың несиелері (несиесі жоқтары да шығады)
select c.first_name, c.last_name, l.principal_amount, l.status
from clients c
left join loans l on c.client_id = l.client_id;

-- 3. RIGHT JOIN: Барлық шоттар және оларға бекітілген карталар
select c.card_number, c.status as card_status, a.iban
from cards c
right join accounts a on c.account_id = a.account_id;

-- 4. FULL OUTER JOIN: барлық клиенттер мен барлық депозиттер
select c.client_id, c.first_name, d.amount as deposit_amount
from clients c
full outer join deposits d on c.client_id = d.client_id;

-- Дәл осы нәтижені LEFT JOIN + UNION + RIGHT JOIN арқылы да алуға болады
select c.first_name, d.amount
from clients c left join deposits d on c.client_id = d.client_id
union
select c.first_name, d.amount
from clients c right join deposits d on c.client_id = d.client_id;

-- 5. 3 кесте (JOIN): Клиент + Шот + Валюта атауы
select c.first_name, c.last_name, a.iban, cur.currency_code
from clients c
join accounts a on c.client_id = a.client_id
join currencies cur on a.currency_id = cur.currency_id;

-- 6. 3 кесте (JOIN): Клиент + Филиал + Шот
select c.first_name, b.branch_name, a.balance
from clients c
join branches b on c.branch_id = b.branch_id
join accounts a on c.client_id = a.client_id;

-- 7. 4 кесте (JOIN): Клиент + Шот + Транзакция + Транзакция түрі
select c.last_name, a.iban, tt.type_name, t.amount
from clients c
join accounts a on c.client_id = a.client_id
join transactions t on a.account_id = t.account_id
join transaction_types tt on t.transaction_type_id = tt.transaction_type_id;

-- 8. JOIN: Несиелер және несие төлемдері
select l.loan_id, l.principal_amount, lp.payment_date, lp.amount as paid_amount
from loans l
left join loan_payments lp on l.loan_id = lp.loan_id;
