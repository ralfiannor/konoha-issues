import datetime
import json

class AchievementEngine:
    def __init__(self, db_connection):
        """
        db_connection: DB connection object supporting .query() and .execute()
        """
        self.db = db_connection

    def update_progress(self, player_id, achievement_code, increment=1):
        """
        Step 1: Record progress for an action (e.g., harvesting).
        If requirement_value is reached, mark as completed.
        """
        # 1. Get data from the achievements catalog
        achievement = self.db.query(
            "SELECT id, requirement_value, name FROM konoha_achievements WHERE code = ?", 
            achievement_code
        )
        if not achievement: return None

        # 2. Upsert player progress
        self.db.execute("""
            INSERT INTO konoha_player_achievements (player_id, achievement_id, progress)
            VALUES (?, ?, ?)
            ON CONFLICT(player_id, achievement_id) 
            DO UPDATE SET progress = konoha_player_achievements.progress + ?
            WHERE completed_at IS NULL
        """, (player_id, achievement.id, increment, increment))

        # 3. Check if achievement was just completed
        stats = self.db.query(
            "SELECT progress, completed_at FROM konoha_player_achievements WHERE player_id = ? AND achievement_id = ?", 
            player_id, achievement.id
        )

        if stats.progress >= achievement.requirement_value and stats.completed_at is None:
            now = datetime.datetime.now()
            self.db.execute(
                "UPDATE konoha_player_achievements SET completed_at = ? WHERE player_id = ? AND achievement_id = ?",
                now, player_id, achievement.id
            )
            return {"status": "unlocked", "name": achievement.name}
        
        return {"status": "progressing", "current": stats.progress}

    def claim_reward(self, player_id, achievement_id):
        """
        Step 2: Deliver rewards (Gold, Titles, etc.)
        Only if the achievement is completed and not previously claimed.
        """
        # Check achievement status for the player
        data = self.db.query("""
            SELECT pa.id, pa.completed_at, pa.claimed_at, a.rewards, a.name
            FROM konoha_player_achievements pa
            JOIN konoha_achievements a ON pa.achievement_id = a.id
            WHERE pa.player_id = ? AND pa.achievement_id = ?
        """, player_id, achievement_id)

        if not data or data.completed_at is None:
            return {"error": "Achievement not yet completed."}
        
        if data.claimed_at is not None:
            return {"error": "Reward already claimed."}

        # Process rewards (JSONB)
        rewards = json.loads(data.rewards) if isinstance(data.rewards, str) else data.rewards
        
        # --- Delivery Logic (Depends on bot's other tables) ---
        if "gold" in rewards:
            self.db.execute("UPDATE konoha_players SET gold = gold + ? WHERE id = ?", 
                            rewards["gold"], player_id)
        
        if "title" in rewards:
            self.db.execute("INSERT INTO konoha_player_titles (player_id, title) VALUES (?, ?)", 
                            player_id, rewards["title"])

        # Mark as claimed
        self.db.execute(
            "UPDATE konoha_player_achievements SET claimed_at = ? WHERE id = ?",
            datetime.datetime.now(), data.id
        )

        return {"status": "claimed", "rewards": rewards}
