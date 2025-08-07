
-- Заполнение таблицы currency
INSERT INTO currency (currency_name, rate) VALUES
('USD', 1.00000000),
('EUR', 1.10000000),
('BTC', 60000.00000000),
('ETH', 3000.00000000);

-- Заполнение таблицы users
INSERT INTO сurrency_exchange.users (first_name, last_name, bday, email, password, coutry, address, is_delete) VALUES
('John', 'Doe', '1990-05-15', 'john.doe@example.com', 'hashed_password1', 'USA', '123 Main St, NY', FALSE),
('Anna', 'Smith', '1985-08-22', 'anna.smith@example.com', 'hashed_password2', 'Germany', 'Berlin Str 45', FALSE),
('Ivan', 'Ivanov', '1995-03-10', 'ivan.ivanov@example.com', 'hashed_password3', 'Russia', 'Moscow, Lenina 12', FALSE);

-- Заполнение таблицы currency_pairs
INSERT INTO сurrency_exchange.currency_pairs (currency_pair_name, base_currency_id, quote_currency_id) VALUES
('BTC/USD', 3, 1),
('ETH/USD', 4, 1),
('EUR/USD', 2, 1);

-- Заполнение таблицы wallets
INSERT INTO wallets (user_id, currency_id, wallet_address, balance, create_date) VALUES
(1, 1, 'USD_wallet_john_123', 1000.50000000, '2025-01-01'),
(1, 3, 'BTC_wallet_john_456', 0.05000000, '2025-01-02'),
(2, 2, 'EUR_wallet_anna_789', 2000.75000000, '2025-01-03'),
(3, 4, 'ETH_wallet_ivan_012', 1.20000000, '2025-01-04');

-- Заполнение таблицы orders
INSERT INTO сurrency_exchange.orders (user_id, wallet_id, currency_pairs_id, order_type, order_status, quantity, price, amount, create_datetime, update_datetime) VALUES
(1, 1, 1, 'buy', 'open', 0.01000000, 60000.00000000, 600.00000000, '2025-08-01 10:00:00', '2025-08-01 10:00:00'),
(2, 3, 3, 'sell', 'closed', 1000.00000000, 1.10000000, 1100.00000000, '2025-08-01 12:00:00', '2025-08-02 09:00:00'),
(3, 4, 2, 'buy', 'canceled', 0.50000000, 3000.00000000, 1500.00000000, '2025-08-02 08:00:00', '2025-08-02 10:00:00');

-- Заполнение таблицы trades
INSERT INTO сurrency_exchange.trades (seller_id, buyer_id, currecurrency_pair_id, amount, trade_datetime) VALUES
(2, 1, 1, 0.01000000, '2025-08-02 11:00:00'),
(3, 2, 2, 0.20000000, '2025-08-02 12:00:00');

-- Заполнение таблицы transactions
INSERT INTO сurrency_exchange.transactions (transactions_datetime, transactions_status, user_id, wallet_id, transactions_type, amount) VALUES
('2025-08-01 09:00:00', 'complete', 1, 1, 'input', 500.00000000),
('2025-08-01 10:30:00', 'pending', 2, 3, 'output', 200.00000000),
('2025-08-02 11:15:00', 'complete', 3, 4, 'transfer', 0.10000000);