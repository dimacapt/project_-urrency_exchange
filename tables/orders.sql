CREATE TABLE сurrency_exchange.orders(  
    order_id SERIAL PRIMARY KEY,
    user_id int,
    wallet_id int,
    currency_pairs_id int,
    order_type VARCHAR(255), -- buy sell
    order_status VARCHAR(255), -- open closed canceled
    quantity DECIMAL(18,8), --колличество
    price DECIMAL(18,8), --цена
    amount DECIMAL(18,8), --сумма
    create_datetime timestamp,
    update_datetime timestamp
); 
ALTER TABLE orders 
ADD CHECK (order_type IN ('buy', 'sell'))

ALTER TABLE orders 
ADD CHECK (order_status IN ('open', 'closed', 'canceled'))


