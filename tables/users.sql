-- Active: 1749668183499@@localhost@5432@postgres@сurrency_exchange
drop Table if EXISTS users


CREATE TABLE сurrency_exchange.users(  
    user_id SERIAL PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR (255),
    bday DATE,
    email VARCHAR (255),
    password VARCHAR (255),
    coutry VARCHAR (255),
    address VARCHAR (255),
    is_delete BOOLEAN
);


