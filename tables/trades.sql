CREATE TABLE сurrency_exchange.trades(  
    trade_id SERIAL PRIMARY KEY,
    seller_id int,
    buyer_id int,
    currecurrency_pair_id int,
    amount DECIMAL(18,8),
    trade_datetime timestamp
);
