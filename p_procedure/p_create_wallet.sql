CREATE OR REPLACE PROCEDURE p_create_wallet(
    p_user_id int,
    p_currency_id int
)
LANGUAGE SQL
as $$
INSERT INTO wallets (
    user_id,
    currency_id,
    wallet_address,
    balance,
    create_date
    )
VALUES (
    p_user_id,
    p_currency_id,
    uuid_generate_v4(),
    0,
    NOW()
)
;
$$


CALL p_create_wallet (3,2)