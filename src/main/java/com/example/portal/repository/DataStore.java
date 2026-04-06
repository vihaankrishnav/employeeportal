package com.example.portal.repository;

import com.example.portal.model.EmployeeProfile;
import com.example.portal.model.Story;
import com.example.portal.model.User;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public final class DataStore {
    private static final List<EmployeeProfile> EMPLOYEES = new ArrayList<>();
    private static final List<Story> STORIES = new ArrayList<>();
    private static final Map<String, User> USERS = new HashMap<>();

    static {
        USERS.put("admin", new User("admin", "admin123", "System Admin", "ADMIN"));
        USERS.put("vishnu", new User("vishnu", "vishnu123", "Vishnu B", "MANAGER"));
        USERS.put("employee1", new User("employee1", "welcome123", "Employee One", "EMPLOYEE"));

        EMPLOYEES.add(new EmployeeProfile(
                "E001", "Alice Johnson", "Ally", "Senior Java Engineer", "Platform",
                "alice.johnson@company.local", "+91-90000-10001", "Bengaluru",
                "Builds secure, scalable services and leads backend modernization.",
                "Spring, Jakarta EE, Docker"
        ));
        EMPLOYEES.add(new EmployeeProfile(
                "E002", "Brian Smith", "Bri", "Product Analyst", "Operations",
                "brian.smith@company.local", "+91-90000-10002", "Hyderabad",
                "Partners with teams to define KPIs and improve delivery flow.",
                "Analytics, SQL, Process Design"
        ));
        EMPLOYEES.add(new EmployeeProfile(
                "E003", "Carol Lee", "Caro", "UX Lead", "Experience",
                "carol.lee@company.local", "+91-90000-10003", "Chennai",
                "Designs simple, accessible experiences for internal enterprise tools.",
                "Design Systems, Research, Figma"
        ));
        EMPLOYEES.add(new EmployeeProfile(
                "E004", "David Kumar", "Dave", "DevOps Engineer", "Infrastructure",
                "david.kumar@company.local", "+91-90000-10004", "Pune",
                "Automates build, release, and observability pipelines across teams.",
                "CI/CD, Kubernetes, Linux"
        ));

        STORIES.add(new Story("S001", "E001", "Modernized the billing service", "Migrated an older servlet module to a cleaner Jakarta-based structure.", "2026-04-01"));
        STORIES.add(new Story("S002", "E002", "Quarterly performance dashboard", "Built a KPI dashboard used by leadership during the latest review cycle.", "2026-03-29"));
        STORIES.add(new Story("S003", "E003", "Unified profile design", "Introduced a reusable profile layout for employee and account pages.", "2026-03-25"));
        STORIES.add(new Story("S004", "E004", "Pipeline hardening", "Added validation and rollback steps to the CI/CD deployment pipeline.", "2026-03-21"));
        STORIES.add(new Story("S005", "E001", "API logging improvements", "Standardized request tracing across all backend entry points.", "2026-03-18"));
    }

    private DataStore() {}

    public static User authenticate(String username, String password) {
        User user = USERS.get(username);
        if (user != null && user.getPassword().equals(password)) {
            return user;
        }
        return null;
    }

    public static List<EmployeeProfile> getEmployees() {
        return Collections.unmodifiableList(EMPLOYEES);
    }

    public static EmployeeProfile getEmployeeById(String id) {
        return EMPLOYEES.stream().filter(emp -> emp.getId().equals(id)).findFirst().orElse(null);
    }

    public static List<Story> getStories() {
        return Collections.unmodifiableList(STORIES);
    }

    public static List<Story> getStoriesForEmployee(String employeeId) {
        return STORIES.stream().filter(story -> story.getEmployeeId().equals(employeeId)).toList();
    }

    public static Map<String, Object> dashboardSummary() {
        Map<String, Object> summary = new HashMap<>();
        summary.put("employeeCount", EMPLOYEES.size());
        summary.put("storyCount", STORIES.size());
        summary.put("departmentCount", EMPLOYEES.stream().map(EmployeeProfile::getDepartment).distinct().count());
        return summary;
    }
}
