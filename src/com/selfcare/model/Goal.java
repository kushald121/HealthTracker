package com.selfcare.model;

import java.sql.Date;
import java.sql.Timestamp;

public class Goal {
    private int id;
    private int userId;
    private String goalType;
    private String title;
    private String description;
    private double targetValue;
    private String unit;
    private Date startDate;
    private Date endDate;
    private boolean isActive;
    private Timestamp createdAt;

    public Goal() {
        this.isActive = true;
    }

    // getters & setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getGoalType() { return goalType; }
    public void setGoalType(String goalType) { this.goalType = goalType; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public double getTargetValue() { return targetValue; }
    public void setTargetValue(double targetValue) { this.targetValue = targetValue; }
    public String getUnit() { return unit; }
    public void setUnit(String unit) { this.unit = unit; }
    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }
    public Date getEndDate() { return endDate; }
    public void setEndDate(Date endDate) { this.endDate = endDate; }
    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    // Utility methods
    public String getGoalTypeDisplayName() {
        switch (goalType) {
            case "water": return "Water Intake";
            case "sleep": return "Sleep";
            case "exercise": return "Exercise";
            case "meditation": return "Meditation";
            case "custom": return "Custom Goal";
            default: return goalType;
        }
    }

    public String getGoalTypeIcon() {
        switch (goalType) {
            case "water": return "💧";
            case "sleep": return "😴";
            case "exercise": return "🏃";
            case "meditation": return "🧘";
            case "custom": return "🎯";
            default: return "🔵";
        }
    }

    public boolean isInProgress() {
        if (!isActive) return false;
        Date today = new Date(System.currentTimeMillis());
        return !today.before(startDate) && (endDate == null || !today.after(endDate));
    }

    public long getDaysRemaining() {
        if (endDate == null) return -1;
        Date today = new Date(System.currentTimeMillis());
        return (endDate.getTime() - today.getTime()) / (1000 * 60 * 60 * 24);
    }
}