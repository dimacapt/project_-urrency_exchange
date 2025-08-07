CREATE OR REPLACE PROCEDURE p_currency_input (
    p_user_id int,
    p_wallet_id int,
    p_amount DECIMAL(18,8)
    )
LANGUAGE SQL

DECLARE ______

as $$

    SELECT true
    INTO _____
    FROM wallets
    WHERE user_id = p_user_id and wallet_id = p_wallet_id;

    IF _____ = true
        THEN (
            INSERT INTO transactions(
                transactions_datetime,
                transactions_status,
                user_id,
                wallet_id,
                transactions_type,
                amount
            )
            VALUES (
                now(),
                'pending',
                p_user_id,
                p_wallet_id,
                'input',
                p_amount
            );

            UPDATE wallets
            SET balance = p_amount
            WHERE 
                wallet_id = p_wallet_id 
                and user_id = p_user_id
            ;
        ) END
        
        ELSE RAISE NOTICE 'The product with id % was not found', id 

    END;

$$

call p_currency_input (2,1,998)