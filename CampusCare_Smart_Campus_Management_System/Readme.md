# CampusCare – Smart Campus Management System

A professional **Smart Campus Management System** developed using **Java Servlets, JSP, JDBC, MySQL, HTML, CSS, and Bootstrap**.

CampusCare provides a centralized platform for managing students, faculty, courses, notices, attendance, complaints, and feedback through role-based dashboards.

---

## 📌 Project Overview

**CampusCare** is a Java-based college ERP-style web application designed to simplify and digitize common campus management activities.

The system provides separate access and functionality for:

* 👨‍💼 Admin
* 👨‍🎓 Student
* 👨‍🏫 Faculty

Users can log in according to their role and access only the modules permitted for them.

The application uses **Java Servlets for request handling, JSP for the user interface, JDBC for database communication, and MySQL for data storage**.

---

## ✨ Features

### 🔐 Authentication

* User Registration
* User Login
* Logout
* Session-based authentication
* Role-based authorization
* Active/Inactive user status
* Deactivated students cannot log in
* Protected pages redirect unauthenticated users to the public landing page

### 👨‍💼 Admin Module

Admin can:

* View students
* Search students
* Add/manage faculty
* Activate students
* Deactivate students
* Delete students
* Manage courses
* Assign courses to departments
* View notices
* Manage complaints
* View feedback
* Access the admin dashboard

### 👨‍🎓 Student Module

Students can:

* View their profile
* View available courses
* View notices
* View attendance
* Submit complaints
* Submit feedback
* Access their dashboard

### 👨‍🏫 Faculty Module

Faculty can:

* View students
* Search students
* Deactivate students
* View courses
* View notices
* Record student attendance
* Access their dashboard

---

## 📚 Course Management

The course management module provides:

* Course listing
* Course code
* Course name
* Department
* Credits
* Add new courses
* Department dropdown
* Admin-only course creation

When adding a course, the department name is displayed instead of showing the department integer ID to the user.

---

## 📢 Notice Management

Users can view available campus notices through the notices module.

The module provides a centralized location for displaying important college announcements.

---

## 📝 Complaint Management

### Student

Students can:

* Submit complaints
* Enter complaint subject
* Enter complaint description
* View complaint status

### Admin

Admin can:

* View complaints
* Update complaint status
* Resolve complaints

Complaint statuses include:

```text
PENDING
IN_PROGRESS
RESOLVED
```

---

## ⭐ Feedback Management

Students can:

* Submit feedback
* Select a rating
* Add comments
* View submitted feedback

Admin can view student feedback.

---

## 📊 Attendance Management

CampusCare contains a database-backed attendance management system.

### Student Attendance

Students can view:

* Overall attendance percentage
* Total courses
* Total recorded classes
* Present classes
* Course-wise attendance
* Course-wise attendance percentage

### Faculty Attendance

Faculty can record:

* Student
* Course
* Date
* Present / Absent

### Automatic Attendance for New Students

Every available course automatically appears in the attendance page for every student.

For a newly registered student, attendance initially appears as:

```text
Total Classes: 0
Present: 0
Attendance: 0.00%
```

Once faculty records attendance, the student's attendance information is automatically updated.

Attendance records are stored in:

```text
attendance_records
```

The application automatically creates the attendance table if it does not already exist.

---

## 🛠️ Technologies Used

| Technology         | Purpose                       |
| ------------------ | ----------------------------- |
| Java               | Backend development           |
| Java Servlets      | Request and response handling |
| JSP                | Dynamic web pages             |
| JDBC               | Database connectivity         |
| MySQL              | Database management           |
| HTML5              | Web page structure            |
| CSS3               | Custom styling                |
| Bootstrap 5.3.3    | Responsive UI                 |
| Apache Tomcat 10.1 | Web server                    |
| Eclipse IDE        | Development environment       |

---

## 🚫 Frameworks Not Used

This project is intentionally developed without frameworks.

The project does **not** use:

* Spring
* Spring Boot
* Hibernate
* JPA
* Struts
* React
* Angular
* Vue
* jQuery
* JavaScript frameworks

The application is built using:

```text
Core Java
Servlets
JSP
JDBC
MySQL
HTML
CSS
Bootstrap
```

---

## 🏗️ Application Architecture

```text
                 Browser
                    │
                    ▼
             HTML / JSP / CSS
                    │
                    ▼
               Servlets
                    │
                    ▼
                 DAO
                    │
                    ▼
                  JDBC
                    │
                    ▼
               MySQL DB
```

---

## 🔒 Authentication Flow

```text
                    CampusCare
                        │
                        ▼
                 Public Landing Page
                     index1.jsp
                        │
                 ┌──────┴──────┐
                 │             │
                Login       Register
                 │
                 ▼
            Authentication
                 │
        ┌────────┼────────┐
        │        │        │
        ▼        ▼        ▼
      ADMIN    STUDENT   FACULTY
        │        │        │
        ▼        ▼        ▼
    Dashboard Dashboard Dashboard
```

Unauthenticated users cannot directly access protected modules.

---

## 👥 Role-Based Access

### Admin

```text
Admin
 │
 ├── Dashboard
 ├── Students
 ├── Faculty
 ├── Courses
 ├── Notices
 ├── Complaints
 └── Feedback
```

### Student

```text
Student
 │
 ├── Dashboard
 ├── Profile
 ├── Courses
 ├── Attendance
 ├── Notices
 ├── Complaints
 └── Feedback
```

### Faculty

```text
Faculty
 │
 ├── Dashboard
 ├── Students
 ├── Courses
 ├── Attendance
 ├── Notices
 └── Profile
```

---

## 📂 Project Structure

```text
CampusCare/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── campuscare/
│       │           │
│       │           ├── dao/
│       │           │   ├── AttendanceDAO.java
│       │           │   ├── ComplaintDAO.java
│       │           │   ├── CourseDAO.java
│       │           │   ├── DepartmentDAO.java
│       │           │   ├── FacultyDAO.java
│       │           │   ├── FeedbackDAO.java
│       │           │   ├── NoticeDAO.java
│       │           │   ├── StudentDAO.java
│       │           │   └── UserDAO.java
│       │           │
│       │           ├── filter/
│       │           │   └── AuthFilter.java
│       │           │
│       │           ├── model/
│       │           │   ├── AttendanceSummary.java
│       │           │   ├── Complaint.java
│       │           │   ├── Course.java
│       │           │   ├── Department.java
│       │           │   ├── Faculty.java
│       │           │   ├── Feedback.java
│       │           │   ├── Notice.java
│       │           │   ├── Student.java
│       │           │   └── User.java
│       │           │
│       │           └── servlet/
│       │               ├── AttendanceServlet.java
│       │               ├── ComplaintServlet.java
│       │               ├── CourseServlet.java
│       │               ├── FacultyServlet.java
│       │               ├── FeedbackServlet.java
│       │               ├── LoginServlet.java
│       │               ├── LogoutServlet.java
│       │               ├── NoticeServlet.java
│       │               ├── RegisterServlet.java
│       │               └── StudentServlet.java
│       │
│       └── webapp/
│           │
│           ├── admin/
│           │   ├── dashboard.jsp
│           │   ├── students.jsp
│           │   └── ...
│           │
│           ├── student/
│           │   ├── dashboard.jsp
│           │   ├── attendance.jsp
│           │   ├── profile.jsp
│           │   └── ...
│           │
│           ├── faculty/
│           │   ├── dashboard.jsp
│           │   ├── attendance.jsp
│           │   └── ...
│           │
│           ├── css/
│           │   └── style.css
│           │
│           ├── index1.jsp
│           ├── index.jsp
│           ├── login.jsp
│           ├── register.jsp
│           ├── courses.jsp
│           ├── notices.jsp
│           ├── complaints.jsp
│           ├── feedback.jsp
│           ├── database_schema.sql
│           │
│           └── WEB-INF/
│               ├── web.xml
│               └── lib/
│                   ├── jakarta.servlet-api-*.jar
│                   └── mysql-connector-j-*.jar
│
└── README.md
```

---

## 🗄️ Database

Database name:

```text
campuscare
```

Create the database using:

```sql
CREATE DATABASE campuscare;
```

Then:

```sql
USE campuscare;
```

The complete database SQL is available in:

```text
database_schema.sql
```

### Main Tables

```text
users
students
faculty
departments
courses
notices
complaints
feedback
attendance_records
```

---

## 📊 Attendance Table

The attendance system uses:

```sql
CREATE TABLE IF NOT EXISTS attendance_records (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    class_date DATE NOT NULL,
    present BOOLEAN NOT NULL DEFAULT FALSE,
    UNIQUE KEY uq_attendance (
        student_id,
        course_id,
        class_date
    )
);
```

The unique constraint prevents duplicate attendance records for the same student, course, and date.

---

## 🔄 Student Status Management

Student status is maintained using:

```text
ACTIVE
INACTIVE
```

### Deactivate

```text
ACTIVE
   ↓
INACTIVE
```

The student remains in the database but cannot log in.

### Activate

Admin can reactivate an inactive student:

```text
INACTIVE
   ↓
ACTIVE
```

### Delete

Admin can permanently delete a student.

Related records are handled before the user record is removed from the database.

---

## 🔐 Database Configuration

Default database configuration:

```text
Database URL:
jdbc:mysql://localhost:3306/campuscare?useSSL=false&serverTimezone=UTC&characterEncoding=UTF-8

Username:
root

Password:
root
```

The database configuration can also be supplied through environment variables:

```text
CAMPUSCARE_DB_URL
CAMPUSCARE_DB_USER
CAMPUSCARE_DB_PASSWORD
```

---

# 🚀 Installation and Setup

## Step 1 – Install Java

Install a suitable JDK and verify:

```bash
java -version
```

---

## Step 2 – Install Eclipse

Install Eclipse IDE with Java Enterprise/Web development support.

---

## Step 3 – Install Apache Tomcat

Use:

```text
Apache Tomcat 10.1
```

This project uses the Jakarta Servlet API.

---

## Step 4 – Install MySQL

Install:

```text
MySQL Server
MySQL Workbench
```

Start the MySQL server.

---

## Step 5 – Create Database

Open MySQL Workbench.

Run:

```sql
CREATE DATABASE campuscare;
USE campuscare;
```

Then execute the SQL from:

```text
database_schema.sql
```

---

## Step 6 – Import Project into Eclipse

In Eclipse:

```text
File
   ↓
Import
   ↓
Existing Projects into Workspace
```

Select the CampusCare project.

---

## Step 7 – Configure Tomcat

Go to:

```text
Window
   ↓
Preferences
   ↓
Server
   ↓
Runtime Environments
```

Add:

```text
Apache Tomcat 10.1
```

Select your Tomcat installation directory.

---

## Step 8 – Run the Project

Right-click the project:

```text
Run As
   ↓
Run on Server
```

Select:

```text
Apache Tomcat 10.1
```

Then click:

```text
Finish
```

---

## 🌐 Application URL

After Tomcat starts, open:

```text
http://localhost:8080/CampusCare/
```

The application opens on the public landing page:

```text
index1.jsp
```

---

# 🧪 Testing

## Authentication Testing

* [ ] Open landing page
* [ ] Register student
* [ ] Login as student
* [ ] Login as faculty
* [ ] Login as admin
* [ ] Logout
* [ ] Try opening protected page without login
* [ ] Verify redirect to `index1.jsp`

---

## Student Management Testing

* [ ] View students
* [ ] Search students
* [ ] Faculty deactivates student
* [ ] Admin deactivates student
* [ ] Admin activates student
* [ ] Admin deletes student
* [ ] Verify deletion in MySQL
* [ ] Verify deactivated student cannot log in

---

## Course Testing

* [ ] View courses
* [ ] Login as admin
* [ ] Open Add Course
* [ ] Select department
* [ ] Enter course code
* [ ] Enter course name
* [ ] Enter credits
* [ ] Submit course
* [ ] Verify course in MySQL

---

## Attendance Testing

### New Student

* [ ] Register a new student
* [ ] Login as student
* [ ] Open Attendance
* [ ] Verify courses appear automatically
* [ ] Verify attendance starts at 0%

### Faculty

* [ ] Login as faculty
* [ ] Open Attendance
* [ ] Select student
* [ ] Select course
* [ ] Select date
* [ ] Select Present
* [ ] Save attendance

### Student

* [ ] Login as student
* [ ] Open Attendance
* [ ] Verify attendance is updated
* [ ] Verify percentage

---

## Complaint Testing

* [ ] Login as student
* [ ] Submit complaint
* [ ] Login as admin
* [ ] View complaint
* [ ] Change complaint status
* [ ] Verify updated status

---

## Feedback Testing

* [ ] Login as student
* [ ] Submit rating
* [ ] Add comments
* [ ] Login as admin
* [ ] View feedback

---

# 🐛 Troubleshooting

## 404 Error

Check:

```text
Tomcat is running
Project is deployed
Project name is CampusCare
```

Then open:

```text
http://localhost:8080/CampusCare/
```

---

## MySQL Connection Error

Check:

```text
MySQL Server → Running
Database → campuscare
Username → root
Password → Correct
```

Also make sure MySQL Connector/J exists inside:

```text
WEB-INF/lib
```

---

## Servlet Error

This project uses:

```java
import jakarta.servlet.*;
import jakarta.servlet.http.*;
```

Therefore use:

```text
Apache Tomcat 10.1+
```

Do not change the imports to `javax.servlet.*`.

---

## Attendance Table Error

The attendance DAO automatically creates:

```text
attendance_records
```

You can also manually create it by executing the SQL in:

```text
database_schema.sql
```

---

# 📈 Future Enhancements

Possible future improvements:

* Timetable Management
* Examination Management
* Marks and Grades
* Fee Management
* Library Management
* Student ID Card Generation
* Email Notifications
* Attendance Reports
* Course Analytics
* PDF Reports
* Academic Performance Analytics
* Advanced Admin Reports

---

# 🎯 Learning Objectives

This project demonstrates practical knowledge of:

* Core Java
* Object-Oriented Programming
* Java Collections
* Servlets
* JSP
* JDBC
* MySQL
* SQL
* CRUD Operations
* MVC-style application organization
* Session Management
* Authentication
* Authorization
* Servlet Filters
* HTML5
* CSS3
* Bootstrap
* Responsive Web Design
* Database Relationships
* Git and GitHub

---

# 👨‍💻 Developer

## Jayanth

### Aspiring Java Full Stack Developer

**CampusCare – Smart Campus Management System** was developed by **Jayanth, an Aspiring Java Full Stack Developer**, to demonstrate practical skills in Java web development, backend development, database management, authentication, authorization, and responsive web application design.

### Technology Focus

```text
Java
Java Servlets
JSP
JDBC
MySQL
HTML5
CSS3
Bootstrap
Apache Tomcat
```

---

# 📌 Project Information

**Project Name:** CampusCare – Smart Campus Management System

**Developer:** Jayanth

**Role:** Aspiring Java Full Stack Developer

**Project Type:** Java Web Application / College ERP

**Backend:** Java Servlets + JDBC

**Frontend:** JSP + HTML + CSS + Bootstrap

**Database:** MySQL

**Server:** Apache Tomcat 10.1

**IDE:** Eclipse

**Frameworks:** None

---

# 📜 License

This project was developed by **Jayanth** for educational, academic, learning, and portfolio purposes.

---

# ⭐ GitHub

If you find this project useful or interesting, consider giving the repository a ⭐ on GitHub.

---

## 👨‍💻 Developed by Jayanth

**Aspiring Java Full Stack Developer**

> Building practical Java applications and continuously improving my skills in backend development, database management, and full-stack web development.
