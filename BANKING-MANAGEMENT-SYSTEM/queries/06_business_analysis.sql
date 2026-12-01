-- Banking Management System (Банк басқару жүйесі)
-- Файл: 06_business_analysis.sql
-- Тақырып: Бизнес-талдау сұраныстары

-- 1. Әр клиенттің шоттарындағы жалпы қалдық (валюта бойынша бөлек)
select c.first_name, c.last_name, cur.currency_code, sum(a.balance) as total_balance
from clients c
join accounts a on c.client_id = a.client_id
join currencies cur on a.currency_id = cur.currency_id
group by c.client_id, c.first_name, c.last_name, cur.currency_code
order by total_balance desc;

-- 2. Филиал бойынша клиенттер саны және шоттардағы жалпы қалдық
select b.branch_name,
       count(distinct c.client_id) as clients_count,
       coalesce(sum(a.balance), 0) as total_balance
from branches b
left join clients c on b.branch_id = c.branch_id
left join accounts a on c.client_id = a.client_id
group by b.branch_id, b.branch_name
order by total_balance desc;

-- 3. Несие бойынша төленген сома мен қалған борыш (негізгі борыш - төленгені)
select c.first_name, c.last_name, l.loan_id, l.principal_amount,
       coalesce(sum(lp.amount), 0) as paid_total,
       l.principal_amount - coalesce(sum(lp.amount), 0) as remaining_debt,
       l.status
from loans l
join clients c on l.client_id = c.client_id
left join loan_payments lp on l.loan_id = lp.loan_id
group by c.first_name, c.last_name, l.loan_id, l.principal_amount, l.status
order by remaining_debt desc;

-- 4. Несиесі де, депозиті де бар клиенттер
select c.first_name, c.last_name
from clients c
where exists (select 1 from loans l where l.client_id = c.client_id)
  and exists (select 1 from deposits d where d.client_id = c.client_id);

-- 5. Транзакция түрлері бойынша операциялар саны мен жалпы сома
select tt.type_name, tt.direction, count(*) as tx_count, sum(t.amount) as total_amount
from transactions t
join transaction_types tt on t.transaction_type_id = tt.transaction_type_id
group by tt.type_name, tt.direction
order by total_amount desc;

-- 6. Сәтті өткен аударымдар: жіберуші мен алушы клиенттер
select cf.last_name as sender, ct.last_name as receiver, tr.amount, tr.transfer_date
from transfers tr
join accounts a_from on tr.from_account_id = a_from.account_id
join clients cf on a_from.client_id = cf.client_id
join accounts a_to on tr.to_account_id = a_to.account_id
join clients ct on a_to.client_id = ct.client_id
where tr.status = 'Completed'
order by tr.transfer_date;

-- 7. Бұғатталған картасы бар клиенттер
select c.first_name, c.last_name, cd.card_number
from cards cd
join accounts a on cd.account_id = a.account_id
join clients c on a.client_id = c.client_id
where cd.status = 'Blocked';
