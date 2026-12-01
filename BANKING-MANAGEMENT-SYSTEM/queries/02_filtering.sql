-- Banking Management System (Банк басқару жүйесі)
-- Файл: 02_filtering.sql
-- Тақырып: Деректерді сүзу (WHERE, AND, OR, NOT, BETWEEN, IN, LIKE)

-- 1. Көп шартты сүзу: балансы 500 000-нан жоғары және мәртебесі 'Active' шоттар (AND)
select account_id, iban, balance
from accounts
where balance > 500000 and status = 'Active';

-- 2. Мәртебесі 'Active' емес немесе сомасы 3 000 000-нан жоғары несиелер (OR + NOT)
select loan_id, client_id, principal_amount, status
from loans
where not status = 'Active' or principal_amount > 3000000;

-- 3. Сомасы 1 000 000 мен 2 500 000 аралығындағы несиелер (BETWEEN)
select loan_id, principal_amount
from loans
where principal_amount between 1000000 and 2500000;

-- 4. Белгілі бір валюта ID-лері бойынша шоттар (IN)
select account_id, currency_id, balance
from accounts
where currency_id in (1, 2);

-- 5. Тегі «ов» немесе «ова» болып аяқталатын клиенттер (LIKE)
select first_name, last_name, phone
from clients
where last_name like '%ов' or last_name like '%ова';
