package com.example.portal.model;

public class User {
    private final String username;
    private final String password;
    private final String displayName;
    private final String role;

    public User(String username, String password, String displayName, String role) {
        this.username = username;
        this.password = password;
        this.displayName = displayName;
        this.role = role;
    }

    public String getUsername() { return username; }
    public String getPassword() { return password; }
    public String getDisplayName() { return displayName; }
    public String getRole() { return role; }
}
