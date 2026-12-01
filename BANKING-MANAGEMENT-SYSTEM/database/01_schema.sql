-- Banking Management System (Банк басқару жүйесі)
-- Файл: 01_schema.sql
-- Тақырып: Кестелерді құру (CREATE TABLE)

create table currencies (
    currency_id serial primary key,
    currency_code varchar(10) not null unique,
    currency_name varchar(80) not null,
    symbol varchar(10)
);

create table branches (
    branch_id serial primary key,
    branch_name varchar(120) not null,
    city varchar(100) not null,
    address varchar(200),
    phone varchar(30)
);

create table clients (
    client_id serial primary key,
    first_name varchar(100) not null,
    last_name varchar(100) not null,
    iin varchar(12) not null unique,
    email varchar(150),
    phone varchar(30),
    branch_id integer not null,
    registration_date date not null,

    constraint fk_client_branch
        foreign key (branch_id)
        references branches(branch_id)
);

create table account_types (
    account_type_id serial primary key,
    type_name varchar(100) not null,
    description varchar(255)
);

create table accounts (
    account_id serial primary key,
    client_id integer not null,
    branch_id integer not null,
    account_type_id integer not null,
    currency_id integer not null,
    iban varchar(34) not null unique,
    balance numeric(14,2) not null default 0.00,
    status varchar(30) not null default 'Active',
    opened_date date not null,

    constraint fk_account_client
        foreign key (client_id)
        references clients(client_id),

    constraint fk_account_branch
        foreign key (branch_id)
        references branches(branch_id),

    constraint fk_account_type
        foreign key (account_type_id)
        references account_types(account_type_id),

    constraint fk_account_currency
        foreign key (currency_id)
        references currencies(currency_id)
);

create table cards (
    card_id serial primary key,
    account_id integer not null,
    card_number varchar(19) not null unique,
    card_type varchar(30) not null,
    expiry_date date not null,
    status varchar(30) not null default 'Active',

    constraint fk_card_account
        foreign key (account_id)
        references accounts(account_id)
);

create table transaction_types (
    transaction_type_id serial primary key,
    type_name varchar(100) not null,
    direction varchar(10) not null check (direction in ('IN', 'OUT'))  -- 'IN' немесе 'OUT'
);

create table transactions (
    transaction_id serial primary key,
    account_id integer not null,
    card_id integer,
    transaction_type_id integer not null,
    amount numeric(14,2) not null,
    transaction_date timestamp not null default current_timestamp,
    status varchar(30) not null default 'Completed',
    description varchar(255),

    constraint fk_tx_account
        foreign key (account_id)
        references accounts(account_id),

    constraint fk_tx_card
        foreign key (card_id)
        references cards(card_id),

    constraint fk_tx_type
        foreign key (transaction_type_id)
        references transaction_types(transaction_type_id)
);

create table transfers (
    transfer_id serial primary key,
    from_account_id integer not null,
    to_account_id integer not null,
    amount numeric(14,2) not null,
    transfer_date timestamp not null default current_timestamp,
    status varchar(30) not null default 'Completed',
    comment varchar(255),

    constraint fk_transfer_from_account
        foreign key (from_account_id)
        references accounts(account_id),

    constraint fk_transfer_to_account
        foreign key (to_account_id)
        references accounts(account_id)
);

create table loans (
    loan_id serial primary key,
    client_id integer not null,
    account_id integer not null,
    principal_amount numeric(14,2) not null,
    interest_rate numeric(5,2) not null,
    term_months integer not null,
    start_date date not null,
    end_date date not null,
    status varchar(30) not null default 'Active',

    constraint fk_loan_client
        foreign key (client_id)
        references clients(client_id),

    constraint fk_loan_account
        foreign key (account_id)
        references accounts(account_id)
);

create table loan_payments (
    loan_payment_id serial primary key,
    loan_id integer not null,
    payment_date date not null,
    amount numeric(14,2) not null,
    status varchar(30) not null default 'Paid',

    constraint fk_loan_payment_loan
        foreign key (loan_id)
        references loans(loan_id)
);

create table deposit_types (
    deposit_type_id serial primary key,
    type_name varchar(100) not null,
    interest_rate numeric(5,2) not null,
    term_months integer not null
);

create table deposits (
    deposit_id serial primary key,
    client_id integer not null,
    account_id integer not null,
    deposit_type_id integer not null,
    amount numeric(14,2) not null,
    start_date date not null,
    end_date date not null,
    status varchar(30) not null default 'Active',

    constraint fk_deposit_client
        foreign key (client_id)
        references clients(client_id),

    constraint fk_deposit_account
        foreign key (account_id)
        references accounts(account_id),

    constraint fk_deposit_type
        foreign key (deposit_type_id)
        references deposit_types(deposit_type_id)
);

create table fees (
    fee_id serial primary key,
    fee_name varchar(120) not null,
    amount numeric(12,2) not null,
    fee_type varchar(50) not null
);

create table payments (
    payment_id serial primary key,
    account_id integer not null,
    fee_id integer,
    service_provider varchar(120) not null,
    amount numeric(14,2) not null,
    payment_date timestamp not null default current_timestamp,
    status varchar(30) not null default 'Completed',

    constraint fk_payment_account
        foreign key (account_id)
        references accounts(account_id),

    constraint fk_payment_fee
        foreign key (fee_id)
        references fees(fee_id)
);
