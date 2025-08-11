INSERT INTO users (first_name,last_name,bday,email,password,coutry,address,is_delete)
VALUES (1,1,1,1,1,1,1,1)


INSERT INTO wallets ()
VALUES (1,1,1,1,1,1,1,1)

select uuid_generate_v4()

CREATE EXTENSION IF NOT EXISTS "uuid-ossp"

 UPDATE transactions
    SET transactions_status = 'failed'
    WHERE transactions_id = 5;

update wallets 
SET balance = balance + amount
WHERE user_id = 1


ALTER TABLE orders 
ADD CHECK (order_type IN ('buy', 'sell'))