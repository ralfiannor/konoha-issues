-- ==========================================
-- SEED DATA: KONOHA VILLAGE ACHIEVEMENTS
-- ==========================================

INSERT INTO konoha_achievements (code, name, description, category, tier, requirement_type, requirement_value, rewards, icon)
VALUES 
-- 1. FARMING
('farm_01', 'First Harvest', 'You have harvested your first crop in the village.', 'farming', 'bronze', 'count', 1, '{"gold": 100, "title": "Farming Rookie"}', '🌱'),
('farm_02', 'Master Farmer', 'Harvest 1,000 total crops.', 'farming', 'gold', 'count', 1000, '{"gold": 2000, "title": "Master Farmer", "cosmetic": "exclusive_pet_skin"}', '🌾'),
('farm_03', 'Season Master', 'Harvest all types of available crops.', 'farming', 'platinum', 'unique', 1, '{"gold": 10000, "badge": "VIP Badge", "vip_days": 3}', '🌻'),

-- 2. FISHING
('fish_01', 'First Catch', 'Catch your first fish in Konoha waters.', 'fishing', 'bronze', 'count', 1, '{"gold": 100, "title": "Fisherman Apprentice"}', '🎣'),
('fish_02', 'Angler', 'Catch 500 fish.', 'fishing', 'silver', 'count', 500, '{"gold": 500, "title": "Expert Angler", "cosmetic": "fiber_rod"}', '🐟'),
('fish_03', 'Legendary Fisherman', 'Catch 10 legendary fish.', 'fishing', 'platinum', 'count', 10, '{"gold": 10000, "badge": "Golden Hook", "vip_days": 3}', '🐋'),

-- 3. MINING
('mine_01', 'First Mine', 'Extract your first mineral.', 'mining', 'bronze', 'count', 1, '{"gold": 100, "title": "Rookie Miner"}', '⛏️'),
('mine_02', 'Deep Diver', 'Reach floor 100 of the mine.', 'mining', 'silver', 'count', 100, '{"gold": 500, "title": "Deep Sea Explorer"}', '💎'),
('mine_03', 'Mining Mogul', 'Collect 1 million minerals.', 'mining', 'platinum', 'count', 1000000, '{"gold": 10000, "badge": "Mountain King", "vip_days": 3}', '🏆'),

-- 4. PETS
('pet_01', 'Pet Owner', 'Adopt your first pet.', 'pet', 'bronze', 'count', 1, '{"gold": 100, "title": "Animal Friend"}', '🐕'),
('pet_02', 'Battle Master', 'Win 100 pet duels.', 'pet', 'gold', 'count', 100, '{"gold": 2000, "title": "Battle Master"}', '⚔️'),
('pet_03', 'Champion', 'Reach 2000 MMR.', 'pet', 'platinum', 'count', 2000, '{"gold": 10000, "badge": "Champion Badge", "vip_days": 3}', '🥇'),

-- 5. SOCIAL
('soc_01', 'Junior Trader', 'Send 100 items to other players.', 'social', 'silver', 'count', 100, '{"gold": 500, "title": "Generous Trader"}', '🤝'),
('soc_02', 'Merchant', 'Sell 1,000 items in the market.', 'social', 'gold', 'count', 1000, '{"gold": 2000, "title": "Konoha Merchant"}', '💰'),

-- 6. TIME
('time_01', 'Weekly Player', 'Log in for 7 consecutive days.', 'time', 'bronze', 'streak', 7, '{"gold": 100, "title": "Consistent"}', '📅'),
('time_02', 'Monthly Player', 'Log in for 30 consecutive days.', 'time', 'silver', 'streak', 30, '{"gold": 500, "title": "Loyal"}', '📆'),
('time_03', 'Veteran', 'Log in for 365 total days.', 'time', 'platinum', 'count', 365, '{"gold": 10000, "badge": "Veteran Badge", "vip_days": 3}', '🏅');
