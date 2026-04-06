package com.example.portal.model;

public class Story {
    private final String id;
    private final String employeeId;
    private final String title;
    private final String summary;
    private final String date;

    public Story(String id, String employeeId, String title, String summary, String date) {
        this.id = id;
        this.employeeId = employeeId;
        this.title = title;
        this.summary = summary;
        this.date = date;
    }

    public String getId() { return id; }
    public String getEmployeeId() { return employeeId; }
    public String getTitle() { return title; }
    public String getSummary() { return summary; }
    public String getDate() { return date; }
}
