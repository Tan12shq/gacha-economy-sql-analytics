-- 1. Seed players
INSERT INTO players VALUES
(1, 'Twi1ight', 'Asia', '2024-09-15', TRUE),
(2, 'Adrii_NY', 'America', '2025-01-10', FALSE),
(3, 'MiyabiMain', 'Asia', '2024-07-04', FALSE),
(4, 'KazuhaEnjoyer', 'Europe', '2024-11-20', TRUE),
(5, 'WhaleLord99', 'America', '2024-07-04', FALSE);

-- 2. Seed banners
INSERT INTO banners VALUES
(101, 'Frostbound Blade', 'Hoshimi Miyabi', 'Character', '2026-11-01', '2026-11-21'),
(102, 'Crimson Eclipse', 'Clorinde', 'Character', '2026-11-22', '2026-12-12'),
(103, 'Starlight Edge', 'Hailstorm Shrine', 'Weapon', '2026-11-01', '2026-11-21');

-- 3. Seed pull history
INSERT INTO pull_history VALUES
-- Twi1ight (F2P, wins 50/50 at 76 pity)
(1001, 1, 101, '2026-11-02 18:10:00', '4-Star W-Engine', 4, FALSE, 75),
(1002, 1, 101, '2026-11-02 18:10:05', 'Hoshimi Miyabi', 5, TRUE, 76),
(1003, 1, 102, '2026-11-25 20:00:00', '4-Star Character', 4, TRUE, 14),

-- Adrii_NY (Loses 50/50 at 80 pity, then gets guaranteed featured at 42 pity)
(1004, 2, 101, '2026-11-03 14:30:00', 'Standard 5-Star', 5, FALSE, 80),
(1005, 2, 101, '2026-11-10 16:45:00', 'Hoshimi Miyabi', 5, TRUE, 42),

-- MiyabiMain (Early 5-star win at 23 pity + weapon win at 64 pity)
(1006, 3, 101, '2026-11-01 11:05:00', 'Hoshimi Miyabi', 5, TRUE, 23),
(1007, 3, 103, '2026-11-01 11:12:00', 'Hailstorm Shrine', 5, TRUE, 64),

-- KazuhaEnjoyer (F2P, loses 50/50 at 78 pity)
(1008, 4, 102, '2026-11-24 09:20:00', 'Standard 5-Star', 5, FALSE, 78),

-- WhaleLord99 (Multiple pulls on Clorinde banner)
(1009, 5, 102, '2026-11-22 12:00:00', 'Clorinde', 5, TRUE, 75),
(1010, 5, 102, '2026-11-22 12:05:00', 'Standard 5-Star', 5, FALSE, 79),
(1011, 5, 102, '2026-11-22 12:10:00', 'Clorinde', 5, TRUE, 31);

-- 4. Seed transactions
INSERT INTO transactions VALUES
(501, 2, '2026-11-03', 'Monthly Pass', 4.99),
(502, 2, '2026-11-09', 'Medium Crystal Pack', 29.99),
(503, 3, '2026-11-01', 'Monthly Pass', 4.99),
(504, 5, '2026-11-22', 'Top-Up Bundle Max', 99.99),
(505, 5, '2026-11-22', 'Top-Up Bundle Max', 99.99);
