CREATE or REPLACE PROCEDURE p_add_user(
    p_first_name VARCHAR(255),
    p_last_name VARCHAR(255),
    p_bday date,
    p_email VARCHAR(255),
    p_password VARCHAR(255),
    p_coutry VARCHAR(255),
    p_address VARCHAR(255),
    p_is_delete BOOLEAN
    )
LANGUAGE SQL
as $$
    INSERT INTO users (
        first_name,
        last_name,
        bday,
        email,
        password,
        coutry,
        address,
        is_delete
        )
    VALUES (
        p_first_name,
        p_last_name,
        p_bday,
        p_email,
        p_password,
        p_coutry,
        p_address,
        p_is_delete
        )
;
$$;

call p_add_user ('David','Scott', '1977-09-01', 'daviiidii@gmail.com', 'dffww5566', 'China', 'st.lala,apt 34', FALSE)