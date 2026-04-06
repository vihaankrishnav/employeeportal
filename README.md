# Enterprise Employee Portal

A Jakarta Servlet + JSP Maven WAR project for Tomcat 10.1.

## Features
- Login / logout with session authentication
- Home dashboard
- Account page
- Stories page
- Employee directory with multiple profile names
- Employee detail pages
- No database: all data is stored in memory

## Demo users
- `admin` / `admin123`
- `vishnu` / `vishnu123`
- `employee1` / `welcome123`

## Requirements
- JDK 17+
- Apache Tomcat 10.1+
- Maven 3.9+ if you want to build locally

## Build
```bash
mvn clean package
```

The WAR will be created at:

```bash
target/enterprise-employee-portal.war
```

## Deploy to Tomcat
Copy the WAR into Tomcat's `webapps` folder and start Tomcat.

## Notes
- This project uses `jakarta.*` APIs, so it matches Tomcat 10.1.
- Since there is no database, restarting the server resets any in-memory state.
