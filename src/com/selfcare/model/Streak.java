package com.selfcare.model;

import java.sql.Date;
import java.sql.Timestamp;

public class Streak {
    private int id;
    private int userId;
    private String streakType;
    private int currentStreak;
    private int longestStreak;
    private Date lastActivityDate;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    public Streak() {
        this.currentStreak = 0;
        this.longestStreak = 0;
    }

    // getters & setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getStreakType() { return streakType; }
    public void setStreakType(String streakType) { this.streakType = streakType; }
    public int getCurrentStreak() { return currentStreak; }
    public void setCurrentStreak(int currentStreak) { this.currentStreak = currentStreak; }
    public int getLongestStreak() { return longestStreak; }
    public void setLongestStreak(int longestStreak) { this.longestStreak = longestStreak; }
    public Date getLastActivityDate() { return lastActivityDate; }
    public void setLastActivityDate(Date lastActivityDate) { this.lastActivityDate = lastActivityDate; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }

    // Utility methods
    public String getStreakTypeDisplayName() {
        switch (streakType) {
            case "water": return "Water Intake";
            case "sleep": return "Sleep";
            case "exercise": return "Exercise";
            case "meditation": return "Meditation";
            case "daily_entry": return "Daily Entry";
            default: return streakType;
        }
    }

    public String getStreakTypeIcon() {
        switch (streakType) {
            case "water": return "💧";
            case "sleep": return "😴";
            case "exercise": return "🏃";
            case "meditation": return "🧘";
            case "daily_entry": return "📅";
            default: return "🔥";
        }
    }

    public boolean isActiveToday() {
        if (lastActivityDate == null) return false;
        Date today = new Date(System.currentTimeMillis());
        return lastActivityDate.equals(today);
    }

    public boolean canExtendStreak() {
        if (lastActivityDate == null) return true;
        Date today = new Date(System.currentTimeMillis());
        Date yesterday = new Date(today.getTime() - 24 * 60 * 60 * 1000);
        return lastActivityDate.equals(yesterday) || lastActivityDate.equals(today);
    }

    public String getStreakBadge() {
        if (currentStreak >= 365) return "🏆"; // Year badge
        if (currentStreak >= 100) return "💎"; // Diamond badge
        if (currentStreak >= 50) return "🥇";  // Gold badge
        if (currentStreak >= 30) return "🥈";  // Silver badge
        if (currentStreak >= 7) return "🥉";   // Bronze badge
        if (currentStreak >= 3) return "🔥";   // Fire badge
        return "⭐"; // Star badge
    }
}