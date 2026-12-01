# Banking Management System

**Тақырып:** Банк басқару жүйесінің дерекқоры (PostgreSQL)

Жобада банктің негізгі деректері сақталатын 15 кесте, тест деректері және SQL сұраныстары бар:
клиенттер, шоттар, карталар, транзакциялар, аударымдар, несиелер, депозиттер, комиссиялар және төлемдер.

## Жоба құрылымы

```
BANKING-MANAGEMENT-SYSTEM/
├── database/
│   ├── 01_schema.sql              кестелерді құру (CREATE TABLE)
│   └── 02_data.sql                тест деректері (INSERT)
├── queries/
│   ├── 01_basic_queries.sql       SELECT, DISTINCT, ORDER BY, LIMIT
│   ├── 02_filtering.sql           WHERE, AND, OR, NOT, BETWEEN, IN, LIKE
│   ├── 03_aggregation.sql         COUNT, SUM, AVG, MIN, MAX, GROUP BY, HAVING
│   ├── 04_joins.sql               INNER, LEFT, RIGHT, FULL JOIN
│   ├── 05_case_update_delete.sql  CASE WHEN, UPDATE, DELETE, ALTER, DROP
│   └── 06_business_analysis.sql   бизнес-талдау сұраныстары
├── docs/                          ER диаграмма және кестелер сипаттамасы
├── presentation/                  презентация
├── results/                       сұраныстар нәтижесінің скриншоттары
└── README.md
```

## Кестелер

`currencies`, `branches`, `clients`, `account_types`, `accounts`, `cards`, `transaction_types`,
`transactions`, `transfers`, `loans`, `loan_payments`, `deposit_types`, `deposits`, `fees`, `payments`.

ER диаграмма мен кестелердің сипаттамасы: [docs/database_description.md](docs/database_description.md)

## Іске қосу

1. PostgreSQL-де жаңа дерекқор құру (мысалы, `banking`).
2. Файлдарды ретімен орындау:

```bash
psql -U postgres -d banking -f database/01_schema.sql
psql -U postgres -d banking -f database/02_data.sql
psql -U postgres -d banking -f queries/01_basic_queries.sql
```

Қалған сұраныс файлдары да осылай орындалады. pgAdmin-де Query Tool ашып, файл мазмұнын қойып орындауға да болады.

`queries/05_case_update_delete.sql` файлының екінші жартысында деректер өзгереді (UPDATE, DELETE, ALTER, DROP),
сондықтан бұл файлды ең соңында орындаған дұрыс.
