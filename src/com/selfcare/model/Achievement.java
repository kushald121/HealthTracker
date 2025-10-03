package com.selfcare.model;

import java.sql.Date;

public class Achievement {
    private int id;
    private int userId;
    private String achievementType;
    private String title;
    private String description;
    private Date earnedDate;
    private int points;
    private String badgeIcon;

    public Achievement() {}

    // getters & setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getAchievementType() { return achievementType; }
    public void setAchievementType(String achievementType) { this.achievementType = achievementType; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public Date getEarnedDate() { return earnedDate; }
    public void setEarnedDate(Date earnedDate) { this.earnedDate = earnedDate; }
    public int getPoints() { return points; }
    public void setPoints(int points) { this.points = points; }
    public String getBadgeIcon() { return badgeIcon; }
    public void setBadgeIcon(String badgeIcon) { this.badgeIcon = badgeIcon; }

    // Utility methods
    public String getAchievementTypeDisplayName() {
        switch (achievementType) {
            case "first_entry": return "First Entry";
            case "streak_week": return "Week Streak";
            case "streak_month": return "Month Streak";
            case "water_goal": return "Water Goal";
            case "exercise_goal": return "Exercise Goal";
            case "sleep_goal": return "Sleep Goal";
            case "meditation_goal": return "Meditation Goal";
            case "wellness_master": return "Wellness Master";
            default: return achievementType.replace("_", " ");
        }
    }

    public String getDefaultBadgeIcon() {
        if (badgeIcon != null && !badgeIcon.isEmpty()) {
            return badgeIcon;
        }
        
        switch (achievementType) {
            case "first_entry": return "🎉";
            case "streak_week": return "🔥";
            case "streak_month": return "💎";
            case "water_goal": return "💧";
            case "exercise_goal": return "🏃";
            case "sleep_goal": return "😴";
            case "meditation_goal": return "🧘";
            case "wellness_master": return "🏆";
            default: return "🏅";
        }
    }

    public boolean isRecent() {
        if (earnedDate == null) return false;
        Date weekAgo = new Date(System.currentTimeMillis() - 7 * 24 * 60 * 60 * 1000);
        return earnedDate.after(weekAgo);
    }
}