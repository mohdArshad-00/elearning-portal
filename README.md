# LearnSphere — Pure Java MVC E-Learning Portal

A complete, working Java MVC web application built with **Core Java 17, Jakarta Servlets 6.1, JSP, JSTL 3.0, JDBC, MySQL, Maven, and Bootstrap 5** — designed for **Eclipse IDE** and **Apache Tomcat v11.0**.

Zero Spring Framework, zero Spring Boot, zero Hibernate/JPA.

## Quick Setup (Eclipse IDE + Tomcat 11 + MySQL)

1. **Create Database & Seed Data**
   - Open MySQL Workbench (or CLI) and run `database/schema.sql`.
   - This creates the `elearning_portal` schema, all 7 tables, and demo data.

2. **Configure Database Credentials**
   - Open `src/main/resources/db.properties` and update `db.username` and `db.password` to match your local MySQL server.

3. **Import into Eclipse IDE**
   - Unzip `elearning-portal-mvc.zip`.
   - In Eclipse: **File → Import → Maven → Existing Maven Projects** → select the `elearning-portal-mvc` folder → **Finish**.
   - Right-click the project → **Maven → Update Project...** (check *Force Update*).

4. **Run on Apache Tomcat v11.0**
   - Ensure Apache Tomcat v11.0 is added in Eclipse (**Servers** view) with JDK 17+.
   - Right-click project → **Run As → Run on Server** → choose **Tomcat v11.0 Server**.
   - Open `http://localhost:8080/elearning-portal/` in your browser.

## Demo Accounts (Password for all: `password123`)
- **Admin:** `admin@elearning.com`
- **Instructor:** `instructor@elearning.com`
- **Student:** `student@elearning.com`
