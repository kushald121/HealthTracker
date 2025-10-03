package com.selfcare.dao;

import com.selfcare.model.Streak;
import com.selfcare.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StreakDAO {

    public static boolean initializeStreaksForUser(int userId) {
        String[] streakTypes = {\"water\", \"sleep\", \"exercise\", \"meditation\", \"daily_entry\"};
        
        for (String type : streakTypes) {
            if (!streakExists(userId, type)) {
                createStreak(userId, type);
            }
        }
        return true;
    }

    private static boolean streakExists(int userId, String streakType) {
        String sql = \"SELECT COUNT(*) FROM streaks WHERE user_id = ? AND streak_type = ?\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setString(2, streakType);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private static boolean createStreak(int userId, String streakType) {
        String sql = \"INSERT INTO streaks (user_id, streak_type) VALUES (?, ?)\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setString(2, streakType);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static List<Streak> getStreaksForUser(int userId) {
        List<Streak> streaks = new ArrayList<>();
        String sql = \"SELECT * FROM streaks WHERE user_id = ? ORDER BY streak_type\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Streak streak = mapResultSetToStreak(rs);
                    streaks.add(streak);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return streaks;
    }

    public static Streak getStreakByType(int userId, String streakType) {
        String sql = \"SELECT * FROM streaks WHERE user_id = ? AND streak_type = ?\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setString(2, streakType);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToStreak(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public static boolean updateStreak(int userId, String streakType, Date activityDate) {
        Date today = new Date(System.currentTimeMillis());
        Date yesterday = new Date(today.getTime() - 24 * 60 * 60 * 1000);
        
        Streak streak = getStreakByType(userId, streakType);
        if (streak == null) {
            // Create streak if it doesn't exist
            createStreak(userId, streakType);
            streak = getStreakByType(userId, streakType);
        }
        
        if (streak.getLastActivityDate() == null) {
            // First activity
            streak.setCurrentStreak(1);
            streak.setLongestStreak(1);
        } else if (activityDate.equals(today)) {
            // Activity today
            if (streak.getLastActivityDate().equals(yesterday)) {
                // Extending streak
                streak.setCurrentStreak(streak.getCurrentStreak() + 1);
                if (streak.getCurrentStreak() > streak.getLongestStreak()) {
                    streak.setLongestStreak(streak.getCurrentStreak());
                }
            } else if (!streak.getLastActivityDate().equals(today)) {
                // Starting new streak
                streak.setCurrentStreak(1);
            }
            // If last activity was today, don't change streak count
        } else {
            // Activity not today - streak might be broken
            long daysDifference = (today.getTime() - activityDate.getTime()) / (1000 * 60 * 60 * 24);
            if (daysDifference > 1) {
                // Streak broken
                streak.setCurrentStreak(0);
            }
        }
        
        streak.setLastActivityDate(activityDate);
        return saveStreak(streak);
    }

    private static boolean saveStreak(Streak streak) {
        String sql = \"UPDATE streaks SET current_streak=?, longest_streak=?, last_activity_date=?, updated_at=CURRENT_TIMESTAMP WHERE id=?\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, streak.getCurrentStreak());
            ps.setInt(2, streak.getLongestStreak());
            ps.setDate(3, streak.getLastActivityDate());
            ps.setInt(4, streak.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static boolean resetStreak(int userId, String streakType) {
        String sql = \"UPDATE streaks SET current_streak=0, last_activity_date=NULL, updated_at=CURRENT_TIMESTAMP WHERE user_id=? AND streak_type=?\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setString(2, streakType);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static int getTotalStreakDays(int userId) {
        String sql = \"SELECT SUM(current_streak) FROM streaks WHERE user_id = ?\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public static int getLongestStreakForUser(int userId) {
        String sql = \"SELECT MAX(longest_streak) FROM streaks WHERE user_id = ?\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private static Streak mapResultSetToStreak(ResultSet rs) throws SQLException {
        Streak streak = new Streak();
        streak.setId(rs.getInt(\"id\"));
        streak.setUserId(rs.getInt(\"user_id\"));
        streak.setStreakType(rs.getString(\"streak_type\"));
        streak.setCurrentStreak(rs.getInt(\"current_streak\"));
        streak.setLongestStreak(rs.getInt(\"longest_streak\"));
        streak.setLastActivityDate(rs.getDate(\"last_activity_date\"));
        streak.setCreatedAt(rs.getTimestamp(\"created_at\"));
        streak.setUpdatedAt(rs.getTimestamp(\"updated_at\"));
        return streak;
    }
}