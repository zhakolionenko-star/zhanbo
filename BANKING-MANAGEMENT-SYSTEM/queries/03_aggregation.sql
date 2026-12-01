-- Banking Management System (Банк басқару жүйесі)
-- Файл: 03_aggregation.sql
-- Тақырып: Агрегаттық функциялар және топтау (COUNT, SUM, AVG, MIN, MAX, GROUP BY, HAVING)

-- 1. Жалпы клиенттер саны (COUNT)
select count(*) as total_clients from clients;

-- 2. Шоттардағы қаражаттың жалпы сомасы (SUM)
select sum(balance) as total_balance from accounts;

-- 3. Шоттардың орташа балансы (AVG)
select avg(balance) as avg_balance from accounts;

-- 4. Ең аз несие сомасы (MIN)
select min(principal_amount) as min_loan from loans;

-- 5. Ең көп депозит сомасы (MAX)
select max(amount) as max_deposit from deposits;

-- 6. Мәртебе бойынша шоттар саны (GROUP BY + HAVING)
select status, count(*) as cnt
from accounts
where balance > 0
group by status
having count(*) >= 1;

-- 7. Валюта бойынша орташа баланс (GROUP BY + HAVING)
select currency_id, avg(balance) as avg_bal
from accounts
where status = 'Active'
group by currency_id
having avg(balance) > 1000;

-- 8. Филиал бойынша клиенттер саны (GROUP BY + HAVING)
select branch_id, count(*) as client_cnt
from clients
where registration_date >= '2024-01-01'
group by branch_id
having count(*) >= 1;

-- 9. Несие мәртебесі бойынша жалпы сома (GROUP BY + HAVING)
select status, sum(principal_amount) as total_loan
from loans
where principal_amount > 500000
group by status
having sum(principal_amount) >= 1000000;

-- 10. Транзакция мәртебесі бойынша сомалар қосындысы (GROUP BY + HAVING)
select status, sum(amount) as total_tx
from transactions
where amount > 10000
group by status
having sum(amount) > 20000;
