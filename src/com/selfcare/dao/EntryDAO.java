package com.selfcare.dao;

import com.selfcare.model.Entry;
import com.selfcare.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EntryDAO {

    public static boolean addEntry(Entry e) {
        String sql = "INSERT INTO entries (user_id, entry_date, water_intake_ml, sleep_hours, exercise_minutes, meditation_minutes, mood, notes) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, e.getUserId());
            ps.setDate(2, e.getEntryDate());
            ps.setInt(3, e.getWaterIntakeMl());
            ps.setDouble(4, e.getSleepHours());
            ps.setInt(5, e.getExerciseMinutes());
            ps.setInt(6, e.getMeditationMinutes());
            ps.setString(7, e.getMood());
            ps.setString(8, e.getNotes());
            return ps.executeUpdate() > 0;
        } catch (SQLException ex) { ex.printStackTrace(); }
        return false;
    }

    public static List<Entry> getEntriesForUser(int userId) {
        List<Entry> list = new ArrayList<>();
        String sql = "SELECT * FROM entries WHERE user_id = ? ORDER BY entry_date DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Entry e = new Entry();
                    e.setId(rs.getInt("id"));
                    e.setUserId(rs.getInt("user_id"));
                    e.setEntryDate(rs.getDate("entry_date"));
                    e.setWaterIntakeMl(rs.getInt("water_intake_ml"));
                    e.setSleepHours(rs.getDouble("sleep_hours"));
                    e.setExerciseMinutes(rs.getInt("exercise_minutes"));
                    e.setMeditationMinutes(rs.getInt("meditation_minutes"));
                    e.setMood(rs.getString("mood"));
                    e.setNotes(rs.getString("notes"));
                    list.add(e);
                }
            }
        } catch (SQLException ex) { ex.printStackTrace(); }
        return list;
    }

    public static Entry findById(int id) {
        String sql = "SELECT * FROM entries WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Entry e = new Entry();
                    e.setId(rs.getInt("id"));
                    e.setUserId(rs.getInt("user_id"));
                    e.setEntryDate(rs.getDate("entry_date"));
                    e.setWaterIntakeMl(rs.getInt("water_intake_ml"));
                    e.setSleepHours(rs.getDouble("sleep_hours"));
                    e.setExerciseMinutes(rs.getInt("exercise_minutes"));
                    e.setMeditationMinutes(rs.getInt("meditation_minutes"));
                    e.setMood(rs.getString("mood"));
                    e.setNotes(rs.getString("notes"));
                    return e;
                }
            }
        } catch (SQLException ex) { ex.printStackTrace(); }
        return null;
    }

    public static boolean updateEntry(Entry e) {
        String sql = "UPDATE entries SET entry_date=?, water_intake_ml=?, sleep_hours=?, exercise_minutes=?, meditation_minutes=?, mood=?, notes=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDate(1, e.getEntryDate());
            ps.setInt(2, e.getWaterIntakeMl());
            ps.setDouble(3, e.getSleepHours());
            ps.setInt(4, e.getExerciseMinutes());
            ps.setInt(5, e.getMeditationMinutes());
            ps.setString(6, e.getMood());
            ps.setString(7, e.getNotes());
            ps.setInt(8, e.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException ex) { ex.printStackTrace(); }
        return false;
    }

    public static boolean deleteEntry(int id) {
        String sql = "DELETE FROM entries WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException ex) { ex.printStackTrace(); }
        return false;
    }
}
