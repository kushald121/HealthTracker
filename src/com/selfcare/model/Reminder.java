package com.selfcare.model;

import java.sql.Time;
import java.sql.Timestamp;

public class Reminder {
    private int id;
    private int userId;
    private String reminderType;
    private String title;
    private String message;
    private Time reminderTime;
    private String daysOfWeek; // "1,2,3,4,5,6,7" format
    private boolean isActive;
    private Timestamp createdAt;

    public Reminder() {
        this.isActive = true;
        this.daysOfWeek = "1,2,3,4,5,6,7"; // All days by default
    }

    // getters & setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getReminderType() { return reminderType; }
    public void setReminderType(String reminderType) { this.reminderType = reminderType; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }
    public Time getReminderTime() { return reminderTime; }
    public void setReminderTime(Time reminderTime) { this.reminderTime = reminderTime; }
    public String getDaysOfWeek() { return daysOfWeek; }
    public void setDaysOfWeek(String daysOfWeek) { this.daysOfWeek = daysOfWeek; }
    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    // Utility methods
    public String getReminderTypeDisplayName() {
        switch (reminderType) {
            case "water": return "Water Reminder";
            case "exercise": return "Exercise Reminder";
            case "meditation": return "Meditation Reminder";
            case "sleep": return "Sleep Reminder";
            case "custom": return "Custom Reminder";
            default: return reminderType;
        }
    }

    public String getReminderTypeIcon() {
        switch (reminderType) {
            case "water": return "💧";
            case "exercise": return "🏃";
            case "meditation": return "🧘";
            case "sleep": return "😴";
            case "custom": return "⏰";
            default: return "🔔";
        }
    }

    public String[] getDaysOfWeekArray() {
        if (daysOfWeek == null || daysOfWeek.isEmpty()) {
            return new String[0];
        }
        return daysOfWeek.split(",");
    }

    public boolean isActiveOnDay(int dayOfWeek) {
        // dayOfWeek: 1=Monday, 7=Sunday
        String[] days = getDaysOfWeekArray();
        for (String day : days) {
            if (String.valueOf(dayOfWeek).equals(day.trim())) {
                return true;
            }
        }
        return false;
    }

    public String getDaysOfWeekDisplayName() {
        String[] days = getDaysOfWeekArray();
        if (days.length == 7) {
            return "Every day";
        }
        if (days.length == 5 && !isActiveOnDay(6) && !isActiveOnDay(7)) {
            return "Weekdays";
        }
        if (days.length == 2 && isActiveOnDay(6) && isActiveOnDay(7)) {
            return "Weekends";
        }
        
        StringBuilder sb = new StringBuilder();
        String[] dayNames = {"", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"};
        for (int i = 0; i < days.length; i++) {
            if (i > 0) sb.append(", ");
            int dayNum = Integer.parseInt(days[i].trim());
            sb.append(dayNames[dayNum]);
        }
        return sb.toString();
    }

    public String getFormattedTime() {
        if (reminderTime == null) return "";
        return reminderTime.toString().substring(0, 5); // HH:MM format
    }
}