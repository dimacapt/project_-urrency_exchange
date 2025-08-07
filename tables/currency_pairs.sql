CREATE TABLE сurrency_exchange.currency_pairs(  
    currency_pair_id SERIAL PRIMARY KEY,
    currency_pair_name VARCHAR(255),
    base_currency_id int,
    quote_currency_id int
);