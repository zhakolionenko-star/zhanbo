-- Banking Management System (Банк басқару жүйесі)
-- Файл: 02_data.sql
-- Тақырып: Кестелерге тест деректерін енгізу (INSERT)

insert into currencies (currency_code, currency_name, symbol) values
('KZT', 'Қазақстан теңгесі', '₸'),
('USD', 'АҚШ доллары', '$'),
('EUR', 'Еуро', '€');

insert into branches (branch_name, city, address, phone) values
('Алматы - Орталық', 'Алматы', 'Абай даңғылы, 52', '+77272500001'),
('Алматы - Медеу', 'Алматы', 'Достық даңғылы, 88', '+77272500002'),
('Астана - Есіл', 'Астана', 'Мәңгілік Ел, 20', '+77172500003'),
('Шымкент - Орталық', 'Шымкент', 'Тәуке хан, 15', '+77252500004');

insert into clients
(first_name, last_name, iin, email, phone, branch_id, registration_date)
values
('Алихан', 'Серікұлы', '980115300111', 'alihan.s@mail.com', '+77011110001', 1, '2024-02-10'),
('Айдана', 'Ермекова', '990420400222', 'aidana.e@mail.com', '+77011110002', 3, '2024-03-15'),
('Данияр', 'Нұрланов', '970812300333', 'daniyar.n@mail.com', '+77011110003', 4, '2024-04-01'),
('Мадина', 'Қасымова', '001105400444', 'madina.k@mail.com', '+77011110004', 1, '2024-05-20'),
('Арман', 'Беков', '950630300555', 'arman.b@mail.com', '+77011110005', 2, '2024-06-12'),
('Аружан', 'Талғатова', '010918400666', 'aruzhan.t@mail.com', '+77011110006', 1, '2024-07-08');

insert into account_types (type_name, description) values
('Ағымдағы шот', 'Күнделікті төлемдер мен аударымдарға арналған шот'),
('Карталық шот', 'Банк картасы бекітілген шот'),
('Жинақ шоты', 'Қаражат жинауға арналған шот');

insert into accounts
(client_id, branch_id, account_type_id, currency_id, iban, balance, status, opened_date)
values
(1, 1, 2, 1, 'KZ119980000001000001', 1250000.00, 'Active', '2024-02-10'),
(2, 3, 2, 1, 'KZ119980000001000002', 840000.00, 'Active', '2024-03-15'),
(3, 4, 1, 1, 'KZ119980000001000003', 430000.00, 'Blocked', '2024-04-01'),
(4, 1, 2, 1, 'KZ119980000001000004', 2150000.00, 'Active', '2024-05-20'),
(5, 2, 1, 2, 'KZ119980000001000005', 5200.00, 'Active', '2024-06-12'),
(6, 1, 3, 1, 'KZ119980000001000006', 1600000.00, 'Active', '2024-07-08');

insert into cards
(account_id, card_number, card_type, expiry_date, status)
values
(1, '4400430112340001', 'Debit', '2028-02-28', 'Active'),
(2, '4400430112340002', 'Debit', '2028-03-31', 'Active'),
(4, '4400430112340003', 'Credit', '2027-05-31', 'Active'),
(5, '4400430112340004', 'Debit', '2028-06-30', 'Blocked');

insert into transaction_types (type_name, direction) values
('Толықтыру', 'IN'),
('Қолма-қол ақша алу', 'OUT'),
('P2P аударым', 'OUT'),
('Қызмет ақысын төлеу', 'OUT'),
('Депозит пайызы', 'IN');

insert into transactions
(account_id, card_id, transaction_type_id, amount, transaction_date, status, description)
values
(1, 1, 1, 500000.00, '2025-06-01 10:15:00', 'Completed', 'Шотты толықтыру'),
(1, 1, 2, 100000.00, '2025-06-02 14:20:00', 'Completed', 'Банкоматтан қолма-қол алу'),
(2, 2, 1, 300000.00, '2025-06-03 09:45:00', 'Completed', 'Жалақы түсуі'),
(3, null, 4, 25000.00, '2025-06-05 16:10:00', 'Completed', 'Коммуналдық төлем'),
(4, 3, 2, 150000.00, '2025-06-07 18:05:00', 'Completed', 'Сауда төлемі');

insert into transfers
(from_account_id, to_account_id, amount, transfer_date, status, comment)
values
(1, 2, 120000.00, '2025-06-04 11:30:00', 'Completed', 'P2P аударым'),
(4, 3, 85000.00, '2025-06-06 15:50:00', 'Completed', 'Қарыз қайтару'),
(2, 4, 50000.00, '2025-06-08 12:10:00', 'Failed', 'Лимиттен асу');

insert into loans
(client_id, account_id, principal_amount, interest_rate, term_months, start_date, end_date, status)
values
(1, 1, 2000000.00, 16.50, 24, '2025-01-10', '2027-01-10', 'Active'),
(3, 3, 1200000.00, 18.00, 12, '2024-12-01', '2025-12-01', 'Overdue'),
(4, 4, 3500000.00, 15.00, 36, '2025-03-01', '2028-03-01', 'Active');

insert into loan_payments
(loan_id, payment_date, amount, status)
values
(1, '2025-02-10', 99500.00, 'Paid'),
(1, '2025-03-10', 99500.00, 'Paid'),
(2, '2025-01-01', 110000.00, 'Paid'),
(3, '2025-04-01', 121200.00, 'Paid');

insert into deposit_types (type_name, interest_rate, term_months) values
('Береке (Алу құқығымен)', 13.50, 12),
('Сенім (Жинақтаушы)', 15.20, 24);

insert into deposits
(client_id, account_id, deposit_type_id, amount, start_date, end_date, status)
values
(6, 6, 1, 1500000.00, '2025-02-01', '2026-02-01', 'Active'),
(2, 2, 2, 900000.00, '2025-04-15', '2027-04-15', 'Active'),
(4, 4, 1, 700000.00, '2025-05-01', '2026-05-01', 'Active');

insert into fees (fee_name, amount, fee_type) values
('Банкаралық аударым комиссиясы', 200.00, 'Transfer'),
('Картаға жылдық қызмет көрсету', 5000.00, 'Card'),
('Коммуналдық төлем комиссиясы', 0.00, 'Payment');

insert into payments
(account_id, fee_id, service_provider, amount, payment_date, status)
values
(3, 3, 'Алматы Су', 12500.00, '2025-06-05 16:05:00', 'Completed'),
(1, 3, 'Kcell / Activ', 8000.00, '2025-06-06 10:20:00', 'Completed'),
(2, 1, 'Қазақтелеком', 15000.00, '2025-06-07 13:40:00', 'Completed');

select * from currencies;
select * from branches;
select * from clients;
select * from account_types;
select * from accounts;
select * from cards;
select * from transaction_types;
select * from transactions;
select * from transfers;
select * from loans;
select * from loan_payments;
select * from deposit_types;
select * from deposits;
select * from fees;
select * from payments;
