# 🎓 CampusCare – Smart Campus Management System

## 📌 Project Overview

**CampusCare** is a Java-based Smart Campus Management System designed to simplify and digitize college management activities.

It provides a centralized platform for managing students, faculty, courses, attendance, notices, complaints, and feedback.

The application provides three different role-based dashboards:

- 👨‍💼 Admin
- 👨‍🎓 Student
- 👨‍🏫 Faculty

Each user can access the functionalities according to their assigned role.

The system is developed using Java Servlets, JSP, JDBC, and MySQL, providing an organized and database-driven campus management solution.

## ✨ Key Features

### 🔐 1. User Authentication
- Student Registration
- User Login and Logout
- Session-based Authentication
- Role-based Authorization
- Active and Inactive User Status
- Protected Pages Using Authentication Filters

### 👨‍💼 2. Admin Module

Admin can:
- View all registered students.
- Search student records.
- Add and manage faculty.
- Activate and deactivate students.
- Delete student records.
- Manage courses.
- Assign courses to departments.
- View campus notices.
- Manage student complaints.
- Update complaint statuses.
- View student feedback.
- Access the admin dashboard.

### 👨‍🎓 3. Student Module

Students can:
- View their personal profile.
- View available courses.
- View campus notices.
- Check attendance records.
- View overall attendance percentage.
- View course-wise attendance.
- Submit complaints.
- Track complaint status.
- Submit feedback and ratings.
- Access the student dashboard.

### 👨‍🏫 4. Faculty Module

Faculty can:
- Access the faculty dashboard.
- View student records.
- Search students.
- Deactivate students.
- View available courses.
- Record student attendance.
- View campus notices.
- Manage their profile.

### 📚 5. Course Management
- View available courses.
- Add new courses.
- Manage course codes and names.
- Assign departments.
- Manage course credits.
- Display department names instead of department IDs.

### 📊 6. Attendance Management
- Faculty can record student attendance.
- Students can view their attendance.
- Course-wise attendance tracking.
- Present and absent records.
- Automatic attendance percentage calculation.
- Attendance records stored in MySQL.
- Prevent duplicate attendance records for the same student, course, and date.

### 📢 7. Notice Management
- Centralized campus announcements.
- Display important college notices.
- Allow users to view available notices.

### 📝 8. Complaint Management
Students can:
- Submit complaints.
- Enter complaint subjects.
- Provide complaint descriptions.
- View complaint status.

Admin can:
- View submitted complaints.
- Update complaint status.
- Resolve complaints.

Complaint statuses:
- PENDING
- IN_PROGRESS
- RESOLVED

### ⭐ 9. Feedback Management
Students can:
- Submit feedback.
- Provide ratings.
- Add comments.
- View submitted feedback.

Admin can view student feedback.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Java | Backend development |
| Java Servlets | Request handling |
| JSP | Dynamic web pages |
| JDBC | Database connectivity |
| MySQL | Database management |
| HTML5 | Web page structure |
| CSS3 | Styling |
| Bootstrap 5.3.3 | Responsive UI |
| Apache Tomcat 10.1 | Web server |
| Eclipse IDE | Development environment |

## 🏗️ Application Architecture

The application follows an MVC-style architecture using Servlets, JSP, DAO, and Model classes.


             User / Browser
                    |
                    ▼
              JSP Pages
                    |
                    ▼
             Java Servlets
                    |
                    ▼
                DAO Layer
                    |
                    ▼
                  JDBC
                    |
                    ▼
               MySQL DB


**Model Layer:** Represents application entities such as Student, Faculty, Course, User, Complaint, and Feedback.

**View Layer:** JSP pages provide the user interface.

**Controller Layer:** Java Servlets handle HTTP requests and application operations.

**DAO Layer:** Handles database operations using JDBC.

**Filter Layer:** AuthFilter manages authentication and role-based access restrictions.

## 📂 Project Structure


CampusCare_Smart_Campus_Management_System/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/campuscare/
│       │       │
│       │       ├── controller/
│       │       │   ├── AttendanceServlet.java
│       │       │   ├── ComplaintServlet.java
│       │       │   ├── CourseServlet.java
│       │       │   ├── FacultyServlet.java
│       │       │   ├── FeedbackServlet.java
│       │       │   ├── LoginServlet.java
│       │       │   ├── LogoutServlet.java
│       │       │   ├── NoticeServlet.java
│       │       │   ├── RegisterServlet.java
│       │       │   └── StudentServlet.java
│       │       │
│       │       ├── dao/
│       │       │   ├── AttendanceDAO.java
│       │       │   ├── ComplaintDAO.java
│       │       │   ├── CourseDAO.java
│       │       │   ├── DepartmentDAO.java
│       │       │   ├── FacultyDAO.java
│       │       │   ├── FeedbackDAO.java
│       │       │   ├── NoticeDAO.java
│       │       │   ├── StudentDAO.java
│       │       │   └── UserDAO.java
│       │       │
│       │       ├── filter/
│       │       │   └── AuthFilter.java
│       │       │
│       │       ├── model/
│       │       │   ├── AttendanceSummary.java
│       │       │   ├── Complaint.java
│       │       │   ├── Course.java
│       │       │   ├── Department.java
│       │       │   ├── Faculty.java
│       │       │   ├── Feedback.java
│       │       │   ├── Notice.java
│       │       │   ├── Student.java
│       │       │   └── User.java
│       │       │
│       │       └── util/
│       │           └── DBConnection.java
│       │
│       └── webapp/
│           ├── admin/
│           ├── student/
│           ├── faculty/
│           ├── css/
│           ├── images/
│           ├── index.jsp
│           ├── index1.jsp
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
│
└── Readme.md


## 🗄️ Database Configuration

**Database Name:** `campuscare`

**Database:** MySQL

The application uses JDBC to connect Java Servlets and DAO classes with the MySQL database.

### Database Connection

The database connection is managed through:

`DBConnection.java`

Default configuration:

jdbc:mysql://localhost:3306/campuscare
Username: *******
Password: *******


The connection also supports environment variables:


CAMPUSCARE_DB_URL
CAMPUSCARE_DB_USER
CAMPUSCARE_DB_PASSWORD


### Main Database Tables

- users
- students
- faculty
- departments
- courses
- notices
- complaints
- feedback
- attendance_records

**Note:** The included `database_schema.sql` creates the database and attendance table. Ensure the remaining application tables are also created before running the application.

## 🚀 Installation and Setup

### Prerequisites

Install the following:

- JDK
- Eclipse IDE
- Apache Tomcat 10.1
- MySQL Server
- MySQL Workbench

### Step 1: Clone the Repository

```bash
git clone <your-github-repository-url>
```

### Step 2: Import into Eclipse

1. Open Eclipse IDE.
2. Select File → Import.
3. Choose Existing Projects into Workspace.
4. Browse to the project directory.
5. Import the CampusCare project.

### Step 3: Configure MySQL

1. Start MySQL Server.
2. Open MySQL Workbench.
3. Execute the SQL file:

```text
src/main/webapp/database_schema.sql
```

4. Ensure the required application tables are available.

### Step 4: Configure Database Connection

Open:

```text
src/main/java/com/campuscare/util/DBConnection.java
```

Update your MySQL username and password if necessary.

### Step 5: Configure Apache Tomcat

1. Add Apache Tomcat 10.1 to Eclipse.
2. Configure the Tomcat server.
3. Add CampusCare to the server.
4. Start the server.

### Step 6: Run the Application

Right-click the project.

Select:

```text
Run As → Run on Server
```

Choose Apache Tomcat 10.1.

### Step 7: Open the Application

Open your browser:

```text
http://localhost:8080/CampusCare/
```

The application opens through the `index1.jsp` landing page.

## 🔒 Security and Authorization

CampusCare implements:
- Session-based authentication.
- Role-based access control.
- Servlet authentication filters.
- Protected admin, student, and faculty pages.
- Active/inactive account management.
- Redirects for unauthenticated users.
- Access restrictions for unauthorized roles.

## 🎯 Learning Outcomes

This project demonstrates practical knowledge of:

- Core Java and OOP concepts.
- Java Servlets and JSP.
- JDBC connectivity.
- MySQL database operations.
- CRUD operations.
- MVC-style architecture.
- DAO design pattern.
- Session management.
- Authentication and authorization.
- Servlet Filters.
- HTML, CSS, and Bootstrap.
- Java web application deployment.

## 🔮 Future Enhancements

- Online Fee Management.
- Examination Management.
- Timetable Management.
- Library Management.
- Email Notifications.
- PDF Report Generation.
- Advanced Attendance Reports.
- Academic Performance Analytics.

## 👨‍💻 Developer

**Jayanth**

Aspiring Java Full Stack Developer

### Project Information

| Category | Details |
|---|---|
| Project Name | CampusCare |
| Project Type | Smart Campus Management System |
| Backend | Java Servlets |
| Frontend | JSP, HTML, CSS, Bootstrap |
| Database | MySQL |
| Connectivity | JDBC |
| Server | Apache Tomcat 10.1 |
| IDE | Eclipse |

## 📜 License

This project is developed for educational, academic, and portfolio purposes.

---

⭐ If you find this project useful, consider giving the repository a star!

**Developed by Jayanth**

*Building practical Java applications and continuously improving my skills in backend and full-stack development.*
