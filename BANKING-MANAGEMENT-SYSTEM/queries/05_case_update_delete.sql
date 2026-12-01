-- Banking Management System (Банк басқару жүйесі)
-- Файл: 05_case_update_delete.sql
-- Тақырып: CASE WHEN, UPDATE, DELETE, ALTER TABLE, DROP TABLE

-- 1. Баланс бойынша клиент сегменті
select account_id, iban, balance,
    case
        when balance >= 1500000 then 'VIP клиент'
        when balance >= 500000 then 'Орташа сегмент'
        else 'Базалық сегмент'
    end as client_segment
from accounts;

-- 2. Несие мәртебесін қазақша көрсету
select loan_id, principal_amount, status,
    case
        when status = 'Overdue' then 'Мерзімі өткен (Ескерту)'
        when status = 'Active' then 'Белсенді'
        else 'Басқа'
    end as status_kz
from loans;

-- 3. Карта мәртебесі бойынша қолжетімділік
select card_id, card_number,
    case
        when status = 'Active' then 'Қолдануға болады'
        else 'Бұғатталған'
    end as availability
from cards;

-- 4. Транзакция сомасына қарай бонус есептеу
select transaction_id, amount,
    case
        when amount >= 300000 then amount * 0.02
        when amount >= 100000 then amount * 0.01
        else 0
    end as bonus_amount
from transactions;

-- 5. UPDATE: Шот балансын жаңарту
update accounts
set balance = balance + 50000
where account_id = 3;

-- 6. UPDATE: Несие мәртебесін өзгерту
update loans
set status = 'Active'
where loan_id = 2;

-- 7. DELETE: Қате өткен аударымды өшіру
delete from transfers
where status = 'Failed';

-- 8. ALTER TABLE: clients кестесіне жаңа баған қосу
alter table clients
add column birth_date date;

-- 9. ALTER TABLE: қосылған бағанның атын өзгерту
alter table clients
rename column birth_date to dob;

-- 10. DROP TABLE: Тестілік кесте құрып, оны өшіру
create table temp_test_table (
    id serial primary key,
    note varchar(50)
);

drop table temp_test_table;
