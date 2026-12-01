-- Banking Management System (Банк басқару жүйесі)
-- Файл: 01_basic_queries.sql
-- Тақырып: Негізгі сұраныстар (SELECT, DISTINCT, ORDER BY, LIMIT)

-- 1. Барлық клиенттерді шығару
select * from clients;

-- 2. Бірегей (қайталанбайтын) шот мәртебелерін алу (DISTINCT)
select distinct status from accounts;

-- 3. Белсенді шоттарды балансы бойынша кему ретімен сұрыптап, алғашқы 3-еуін алу (WHERE + ORDER BY + LIMIT)
select iban, balance, status
from accounts
where status = 'Active'
order by balance desc
limit 3;
