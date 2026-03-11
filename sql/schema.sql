-- ==========================================
-- KONOHA ACHIEVEMENT SYSTEM STRUCTURE
-- ==========================================

-- 1. Achievement Definitions (Catalog)
CREATE TABLE IF NOT EXISTS konoha_achievements (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    category VARCHAR(50), -- farming, fishing, mining, pet, social, collection, time
    tier VARCHAR(20),     -- bronze, silver, gold, platinum
    requirement_type VARCHAR(50), -- count, unique, streak
    requirement_value INT NOT NULL,
    rewards JSONB,        -- {"gold": 100, "title": "Master"}
    icon VARCHAR(10),     -- Achievement Emoji
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Player Progress and Ownership
CREATE TABLE IF NOT EXISTS konoha_player_achievements (
    id SERIAL PRIMARY KEY,
    player_id INT NOT NULL, 
    achievement_id INT REFERENCES konoha_achievements(id),
    progress INT DEFAULT 0,
    completed_at TIMESTAMP NULL,
    claimed_at TIMESTAMP NULL,
    UNIQUE (player_id, achievement_id)
);

-- 3. Indices for fast progress lookup
CREATE INDEX idx_player_progress ON konoha_player_achievements(player_id);
