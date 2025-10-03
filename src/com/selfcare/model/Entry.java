package com.selfcare.model;

import java.sql.Date;
import java.sql.Timestamp;

public class Entry {
    private int id;
    private int userId;
    private Date entryDate;
    private int waterIntakeMl;
    private double sleepHours;
    private int exerciseMinutes;
    private int meditationMinutes;
    private String mood;
    private String notes;
    private int energyLevel;        // 1-10 scale
    private int stressLevel;        // 1-10 scale
    private int productivityScore;  // 1-10 scale
    private Timestamp createdAt;
    private Timestamp updatedAt;

    public Entry() {
        this.energyLevel = 5;
        this.stressLevel = 5;
        this.productivityScore = 5;
        this.mood = "neutral";
    }

    // getters & setters
    public int getId(){ return id; }
    public void setId(int id){ this.id = id; }
    public int getUserId(){ return userId; }
    public void setUserId(int userId){ this.userId = userId; }
    public Date getEntryDate(){ return entryDate; }
    public void setEntryDate(Date entryDate){ this.entryDate = entryDate; }
    public int getWaterIntakeMl(){ return waterIntakeMl; }
    public void setWaterIntakeMl(int waterIntakeMl){ this.waterIntakeMl = waterIntakeMl; }
    public double getSleepHours(){ return sleepHours; }
    public void setSleepHours(double sleepHours){ this.sleepHours = sleepHours; }
    public int getExerciseMinutes(){ return exerciseMinutes; }
    public void setExerciseMinutes(int exerciseMinutes){ this.exerciseMinutes = exerciseMinutes; }
    public int getMeditationMinutes(){ return meditationMinutes; }
    public void setMeditationMinutes(int meditationMinutes){ this.meditationMinutes = meditationMinutes; }
    public String getMood(){ return mood; }
    public void setMood(String mood){ this.mood = mood; }
    public String getNotes(){ return notes; }
    public void setNotes(String notes){ this.notes = notes; }
    
    public int getEnergyLevel(){ return energyLevel; }
    public void setEnergyLevel(int energyLevel){ this.energyLevel = energyLevel; }
    public int getStressLevel(){ return stressLevel; }
    public void setStressLevel(int stressLevel){ this.stressLevel = stressLevel; }
    public int getProductivityScore(){ return productivityScore; }
    public void setProductivityScore(int productivityScore){ this.productivityScore = productivityScore; }
    public Timestamp getCreatedAt(){ return createdAt; }
    public void setCreatedAt(Timestamp createdAt){ this.createdAt = createdAt; }
    public Timestamp getUpdatedAt(){ return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt){ this.updatedAt = updatedAt; }
    
    // Utility methods
    public String getMoodEmoji() {
        switch (mood) {
            case "very_sad": return "😢";
            case "sad": return "😔";
            case "neutral": return "😐";
            case "happy": return "😊";
            case "very_happy": return "😄";
            default: return "😐";
        }
    }
    
    public String getMoodDisplayName() {
        switch (mood) {
            case "very_sad": return "Very Sad";
            case "sad": return "Sad";
            case "neutral": return "Neutral";
            case "happy": return "Happy";
            case "very_happy": return "Very Happy";
            default: return "Neutral";
        }
    }
    
    public double getWellnessScore() {
        // Calculate overall wellness score (0-100)
        double waterScore = Math.min(waterIntakeMl / 20.0, 100); // 2000ml = 100
        double sleepScore = Math.min((sleepHours / 8.0) * 100, 100); // 8 hours = 100
        double exerciseScore = Math.min((exerciseMinutes / 30.0) * 100, 100); // 30 min = 100
        double meditationScore = Math.min((meditationMinutes / 10.0) * 100, 100); // 10 min = 100
        double moodScore = getMoodScore();
        double energyScore = (energyLevel / 10.0) * 100;
        double stressScore = ((10 - stressLevel) / 10.0) * 100; // Lower stress = higher score
        double productivityScore = (this.productivityScore / 10.0) * 100;
        
        return (waterScore + sleepScore + exerciseScore + meditationScore + 
                moodScore + energyScore + stressScore + productivityScore) / 8.0;
    }
    
    private double getMoodScore() {
        switch (mood) {
            case "very_sad": return 20;
            case "sad": return 40;
            case "neutral": return 60;
            case "happy": return 80;
            case "very_happy": return 100;
            default: return 60;
        }
    }
}
