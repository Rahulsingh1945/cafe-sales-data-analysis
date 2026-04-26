CREATE TABLE transactions_raw (
    transaction_id TEXT,
    item TEXT,
    quantity TEXT,
    price_per_unit TEXT,
    total_spent TEXT,
    payment_method TEXT,
    location TEXT,
    transaction_date TEXT
);

COPY transactions_raw(transaction_id, item, quantity, price_per_unit, total_spent, payment_method, location, transaction_date)
FROM 'C:\project list\cafe_sql\dirty_cafe_sales.csv'
DELIMITER ','
CSV HEADER;

SELECT * 
FROM transactions_raw;












