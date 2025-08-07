CREATE OR REPLACE PROCEDURE p_currency_transfer(
    p_user_id1 INT, 
    p_user_id2 INT, 
    p_amount DECIMAL(18,8), 
    p_currency_id INT
)
LANGUAGE SQL
as $$

    UPDATE wallets 
    SET balance = balance - p_amount
    WHERE user_id = p_user_id1
        and currency_id = p_currency_id;


    UPDATE wallets 
    SET balance = balance + p_amount
    WHERE user_id = p_user_id2
         and currency_id = p_currency_id;


    INSERT INTO transactions(
        transactions_datetime,
        transactions_status,
        user_id,
        wallet_id,
        transactions_type,
        amount
        )
    SELECT 
        now(),
        'complete',
        p_user_id1,
        wallet_id,
        'tranfer',
        - p_amount 
    FROM wallets
    WHERE user_id = p_user_id1
        and currency_id = p_currency_id
;
    INSERT INTO transactions(
        transactions_datetime,
        transactions_status,
        user_id,
        wallet_id,
        transactions_type,
        amount
        )
    SELECT 
        now(),
        'complete',
        p_user_id1,
        wallet_id,
        'tranfer',
         p_amount 
    FROM wallets
    WHERE user_id = p_user_id2
        and currency_id = p_currency_id;
$$

call p_currency_transfer (3,2,450,2)