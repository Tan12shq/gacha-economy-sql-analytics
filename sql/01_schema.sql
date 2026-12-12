-- 1. Player accounts & spending tier
CREATE TABLE players (
    player_id INT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    server_region VARCHAR(20) NOT NULL,
    signup_date DATE NOT NULL,
    is_f2p BOOLEAN NOT NULL
);

-- 2. Limited & standard banners
CREATE TABLE banners (
    banner_id INT PRIMARY KEY,
    banner_name VARCHAR(100) NOT NULL,
    featured_character VARCHAR(50) NOT NULL,
    banner_type VARCHAR(20) NOT NULL, -- 'Character', 'Weapon', 'Standard'
    start_date DATE NOT NULL,
    end_date DATE NOT NULL
);

-- 3. Individual gacha pull telemetry
CREATE TABLE pull_history (
    pull_id INT PRIMARY KEY,
    player_id INT REFERENCES players(player_id),
    banner_id INT REFERENCES banners(banner_id),
    pull_timestamp TIMESTAMP NOT NULL,
    item_name VARCHAR(50) NOT NULL,
    rarity INT NOT NULL, -- 3, 4, or 5
    is_featured BOOLEAN NOT NULL,
    pity_count INT NOT NULL -- Pulls since last 5-star
);

-- 4. Top-up & monthly pass purchases
CREATE TABLE transactions (
    tx_id INT PRIMARY KEY,
    player_id INT REFERENCES players(player_id),
    tx_date DATE NOT NULL,
    package_name VARCHAR(50) NOT NULL,
    amount_usd DECIMAL(10, 2) NOT NULL
);
