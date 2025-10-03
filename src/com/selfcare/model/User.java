package com.selfcare.model;

import java.sql.Timestamp;

public class User {
    private int id;
    private String name;
    private String email;
    private String passwordHash;
    private String profileImage;
    private Timestamp dateJoined;
    private Timestamp lastLogin;
    private String themePreference;
    private boolean notificationEnabled;

    public User() {
        this.themePreference = "light";
        this.notificationEnabled = true;
    }
    
    public User(int id, String name, String email, String passwordHash) {
        this();
        this.id = id; 
        this.name = name; 
        this.email = email; 
        this.passwordHash = passwordHash;
    }

    // getters & setters
    public int getId(){ return id; }
    public void setId(int id){ this.id = id; }
    public String getName(){ return name; }
    public void setName(String name){ this.name = name; }
    public String getEmail(){ return email; }
    public void setEmail(String email){ this.email = email; }
    public String getPasswordHash(){ return passwordHash; }
    public void setPasswordHash(String passwordHash){ this.passwordHash = passwordHash; }
    
    public String getProfileImage(){ return profileImage; }
    public void setProfileImage(String profileImage){ this.profileImage = profileImage; }
    public Timestamp getDateJoined(){ return dateJoined; }
    public void setDateJoined(Timestamp dateJoined){ this.dateJoined = dateJoined; }
    public Timestamp getLastLogin(){ return lastLogin; }
    public void setLastLogin(Timestamp lastLogin){ this.lastLogin = lastLogin; }
    public String getThemePreference(){ return themePreference; }
    public void setThemePreference(String themePreference){ this.themePreference = themePreference; }
    public boolean isNotificationEnabled(){ return notificationEnabled; }
    public void setNotificationEnabled(boolean notificationEnabled){ this.notificationEnabled = notificationEnabled; }
    
    public String getDisplayName() {
        return name != null ? name : email.split("@")[0];
    }
    
    public boolean isDarkTheme() {
        return "dark".equals(themePreference);
    }
}
