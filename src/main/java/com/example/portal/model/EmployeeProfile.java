package com.example.portal.model;

public class EmployeeProfile {
    private final String id;
    private final String fullName;
    private final String profileName;
    private final String title;
    private final String department;
    private final String email;
    private final String phone;
    private final String location;
    private final String bio;
    private final String skill;

    public EmployeeProfile(String id, String fullName, String profileName, String title, String department,
                           String email, String phone, String location, String bio, String skill) {
        this.id = id;
        this.fullName = fullName;
        this.profileName = profileName;
        this.title = title;
        this.department = department;
        this.email = email;
        this.phone = phone;
        this.location = location;
        this.bio = bio;
        this.skill = skill;
    }

    public String getId() { return id; }
    public String getFullName() { return fullName; }
    public String getProfileName() { return profileName; }
    public String getTitle() { return title; }
    public String getDepartment() { return department; }
    public String getEmail() { return email; }
    public String getPhone() { return phone; }
    public String getLocation() { return location; }
    public String getBio() { return bio; }
    public String getSkill() { return skill; }
}
