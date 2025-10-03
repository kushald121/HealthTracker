package com.selfcare.model;

import java.sql.Timestamp;

public class CustomActivity {
    private int id;
    private int userId;
    private String activityName;
    private String unit;
    private String icon;
    private String color;
    private boolean isActive;
    private Timestamp createdAt;

    public CustomActivity() {
        this.unit = "times";
        this.icon = "activity";
        this.color = "#007bff";
        this.isActive = true;
    }

    // getters & setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getActivityName() { return activityName; }
    public void setActivityName(String activityName) { this.activityName = activityName; }
    public String getUnit() { return unit; }
    public void setUnit(String unit) { this.unit = unit; }
    public String getIcon() { return icon; }
    public void setIcon(String icon) { this.icon = icon; }
    public String getColor() { return color; }
    public void setColor(String color) { this.color = color; }
    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    // Utility methods
    public String getIconEmoji() {
        switch (icon) {
            case "book": return "📚";
            case "pill": return "💊";
            case "users": return "👥";
            case "music": return "🎵";
            case "camera": return "📷";
            case "heart": return "❤️";
            case "star": return "⭐";
            case "coffee": return "☕";
            case "game": return "🎮";
            case "art": return "🎨";
            case "phone": return "📱";
            case "car": return "🚗";
            case "home": return "🏠";
            case "work": return "💼";
            case "study": return "📖";
            default: return "🔵";
        }
    }

    public String getDisplayUnit() {
        switch (unit) {
            case "times": return "times";
            case "minutes": return "min";
            case "hours": return "hrs";
            case "pages": return "pages";
            case "glasses": return "glasses";
            case "tablets": return "tablets";
            case "cups": return "cups";
            case "kilometers": return "km";
            case "miles": return "miles";
            default: return unit;
        }
    }
}