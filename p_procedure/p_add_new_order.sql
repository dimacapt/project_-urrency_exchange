CREATE OR REPLACE PROCEDURE p_add_new_order(
    p_user_id int,
    p_wallet_id int,
    p_currency_pairs_id int,
    p_order_type VARCHAR(255),
    p_quantity DECIMAL(18,8),
    p_price DECIMAL(18,8)
)
LANGUAGE SQL
as $$
INSERT INTO orders (
    user_id,
    wallet_id,
    currency_pairs_id,
    order_type, -- 'buy' sell
    order_status, -- open closed canceled
    quantity, --колличество
    price, --цена
    amount, --сумма
    create_datetime
    )
VALUES (
    p_user_id,
    p_wallet_id,
    p_currency_pairs_id,
    p_order_type, 
    'open', 
    p_quantity,
    p_price, 
    p_price * p_quantity, 
    now()
)
;
$$

call p_add_new_order(1,1,1,'bu',100,87)