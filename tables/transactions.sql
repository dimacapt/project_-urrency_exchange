CREATE TABLE сurrency_exchange.transactions(  
    transactions_id SERIAL PRIMARY KEY,
    transactions_datetime TIMESTAMP,
    transactions_status VARCHAR(255), -- pending in_progress complete failed
    user_id int,
    wallet_id int,
    transactions_type VARCHAR(255), --input output tranfer
    amount DECIMAL(18,8)
);