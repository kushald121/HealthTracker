package com.selfcare.dao;

import com.selfcare.model.Goal;
import com.selfcare.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class GoalDAO {

    public static boolean addGoal(Goal goal) {
        String sql = \"INSERT INTO goals (user_id, goal_type, title, description, target_value, unit, start_date, end_date, is_active) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, goal.getUserId());
            ps.setString(2, goal.getGoalType());
            ps.setString(3, goal.getTitle());
            ps.setString(4, goal.getDescription());
            ps.setDouble(5, goal.getTargetValue());
            ps.setString(6, goal.getUnit());
            ps.setDate(7, goal.getStartDate());
            ps.setDate(8, goal.getEndDate());
            ps.setBoolean(9, goal.isActive());
            
            int result = ps.executeUpdate();
            if (result > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        goal.setId(rs.getInt(1));
                    }
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static List<Goal> getGoalsForUser(int userId) {
        List<Goal> goals = new ArrayList<>();
        String sql = \"SELECT * FROM goals WHERE user_id = ? ORDER BY created_at DESC\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Goal goal = mapResultSetToGoal(rs);
                    goals.add(goal);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return goals;
    }

    public static List<Goal> getActiveGoalsForUser(int userId) {
        List<Goal> goals = new ArrayList<>();
        String sql = \"SELECT * FROM goals WHERE user_id = ? AND is_active = TRUE ORDER BY created_at DESC\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Goal goal = mapResultSetToGoal(rs);
                    goals.add(goal);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return goals;
    }

    public static Goal findById(int id) {
        String sql = \"SELECT * FROM goals WHERE id = ?\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToGoal(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public static boolean updateGoal(Goal goal) {
        String sql = \"UPDATE goals SET goal_type=?, title=?, description=?, target_value=?, unit=?, start_date=?, end_date=?, is_active=? WHERE id=?\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, goal.getGoalType());
            ps.setString(2, goal.getTitle());
            ps.setString(3, goal.getDescription());
            ps.setDouble(4, goal.getTargetValue());
            ps.setString(5, goal.getUnit());
            ps.setDate(6, goal.getStartDate());
            ps.setDate(7, goal.getEndDate());
            ps.setBoolean(8, goal.isActive());
            ps.setInt(9, goal.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static boolean deleteGoal(int id) {
        String sql = \"DELETE FROM goals WHERE id = ?\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static boolean toggleGoalStatus(int id) {
        String sql = \"UPDATE goals SET is_active = NOT is_active WHERE id = ?\";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private static Goal mapResultSetToGoal(ResultSet rs) throws SQLException {
        Goal goal = new Goal();
        goal.setId(rs.getInt(\"id\"));
        goal.setUserId(rs.getInt(\"user_id\"));
        goal.setGoalType(rs.getString(\"goal_type\"));
        goal.setTitle(rs.getString(\"title\"));
        goal.setDescription(rs.getString(\"description\"));
        goal.setTargetValue(rs.getDouble(\"target_value\"));
        goal.setUnit(rs.getString(\"unit\"));
        goal.setStartDate(rs.getDate(\"start_date\"));
        goal.setEndDate(rs.getDate(\"end_date\"));
        goal.setActive(rs.getBoolean(\"is_active\"));
        goal.setCreatedAt(rs.getTimestamp(\"created_at\"));
        return goal;
    }
}