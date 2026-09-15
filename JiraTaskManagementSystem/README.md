# Jira Task Management System (Task - Orbit)

A web-based **Task Management System** developed by **Jayanth Jalli** using Java, JDBC, Servlets, JSP, HTML, CSS, Bootstrap, and MySQL.

The application provides a simple Jira-inspired workspace where users can register, log in, create tasks, view tasks, update tasks, delete tasks, and manage task status, priority, and due dates and Modern, memorable, suggests tasks moving through a workflow.

---

## 👨‍💻 Developed By

Jayanth Jalli

---

## 📌 Project Overview

The **Jira Task Management System** is a Java web application designed to manage project tasks through a clean and responsive dashboard.

The project follows the **MVC-style separation** of Model, DAO, Controller, and View components without using frameworks such as Spring or Hibernate.

### Main Modules

- User Registration
- User Login
- Session Management
- Role Selection
- Task Dashboard
- Create Task
- View All Tasks
- Edit / Update Task
- Delete Task
- Task Status Management
- Task Priority Management
- Task Due Date
- Logout

---

## ✨ Features

### 🔐 User Management

- New user registration
- Email and password based login
- Session-based authentication
- Logout functionality
- User role selection during registration

### 👥 User Roles

The registration page supports:

- `SCRUM_MASTER`
- `PRODUCT_OWNER`
- `DEVELOPER`
- `TESTER`

> Note: Roles are stored with the user account and displayed in the dashboard. Role-specific permissions are not implemented in the current version.

### 📋 Task Management

Users can:

- Create new tasks
- View their tasks
- Edit existing tasks
- Delete tasks
- Set task status
- Set task priority
- Set a due date
- Add task descriptions

### 📊 Dashboard

The dashboard displays:

- Total Tasks
- To Do Tasks
- In Progress Tasks
- Completed Tasks
- Recent Tasks
- Task status badges
- Task priority badges
- Due dates
- Edit and Delete actions

### 📱 Responsive UI

The application uses Bootstrap and custom CSS to provide a responsive interface for:

- Desktop
- Laptop
- Tablet
- Mobile devices

---

## 🛠️ Technologies Used

| Technology          | Purpose                          |
| ------------------- | -------------------------------- |
| Java                | Application development          |
| JDBC                | Database connectivity            |
| Jakarta Servlets    | Request handling and controllers |
| JSP                 | Dynamic web pages                |
| HTML5               | Page structure                   |
| CSS3                | Custom styling                   |
| Bootstrap 5.3.3     | Responsive UI                    |
| Bootstrap Icons     | UI icons                         |
| MySQL               | Database                         |
| Apache Tomcat 10.1+ | Web server                       |
| Eclipse / VS Code   | Development environment          |

---

## 🏗️ Project Architecture

JiraTaskManagementSystem
│
├── src/main/java
│ └── com/jira
│ │
│ ├── controller
│ │ ├── RegisterUserServlet.java
│ │ ├── LoginUserServlet.java
│ │ ├── TaskListServlet.java
│ │ ├── CreateTaskServlet.java
│ │ ├── UpdateTaskServlet.java
│ │ ├── DeleteTaskServlet.java
│ │ └── LogoutServlet.java
│ │
│ ├── dao
│ │ ├── UserDAO.java
│ │ └── TaskDAO.java
│ │
│ ├── model
│ │ ├── User.java
│ │ └── Task.java
│ │
│ └── util
│ └── DBConnection.java
│
└── src/main/webapp
│
├── loginUser.jsp
├── registerUser.jsp
├── task-home.jsp
├── create-task.jsp
├── update-task.jsp
│
├── css
│ └── style.css
│
├── META-INF
│ └── MANIFEST.MF
│
└── WEB-INF
├── web.xml
└── lib
├── jakarta.servlet-api_6.1.0.jar
└── mysql-connector-j-9.6.0.jar

---

## 🔄 Application Flow

### Registration Flow

registerUser.jsp
↓
RegisterUserServlet
↓
UserDAO
↓
MySQL users table
↓
loginUser.jsp

### Login Flow

loginUser.jsp
↓
LoginUserServlet
↓
UserDAO
↓
MySQL users table
↓
HTTP Session
↓
TaskListServlet
↓
task-home.jsp

### Create Task Flow

create-task.jsp
↓
CreateTaskServlet
↓
TaskDAO.createTask()
↓
MySQL tasks table
↓
TaskListServlet
↓
task-home.jsp

### Edit Task Flow

Edit Button
↓
UpdateTaskServlet (GET)
↓
TaskDAO.getTaskById()
↓
update-task.jsp
↓
UpdateTaskServlet (POST)
↓
TaskDAO.updateTask()
↓
TaskListServlet
↓
Updated Task

### Delete Task Flow

Delete Button
↓
DeleteTaskServlet
↓
TaskDAO.deleteTaskById()
↓
MySQL
↓
TaskListServlet

### Logout Flow

Logout
↓
LogoutServlet
↓
Session Invalidate
↓
loginUser.jsp

---

## 🗄️ Database Setup

The application currently connects to a MySQL database named:

Jirataskmanagement

Create the database:

CREATE DATABASE IF NOT EXISTS Jirataskmanagement;

USE Jirataskmanagement;

### Users Table

CREATE TABLE IF NOT EXISTS users (
id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
email VARCHAR(150) NOT NULL UNIQUE,
password VARCHAR(100) NOT NULL,
role VARCHAR(50) NOT NULL
);

### Tasks Table

CREATE TABLE IF NOT EXISTS tasks (
id INT PRIMARY KEY AUTO_INCREMENT,
title VARCHAR(200) NOT NULL,
description VARCHAR(1000),
status VARCHAR(30) NOT NULL,
priority VARCHAR(30) NOT NULL,
due_date DATE,
user_id INT NOT NULL,
CONSTRAINT fk_tasks_user
FOREIGN KEY (user_id) REFERENCES users(id)
ON DELETE CASCADE
);

---

## 🔌 Database Configuration

Database connection is configured in:

src/main/java/com/jira/util/DBConnection.java

Current configuration:

private static final String URL =
"jdbc:mysql://localhost:3306/Jirataskmanagement?useSSL=false&serverTimezone=UTC";

private static final String USER = "my";

private static final String PASSWORD = "my";

Change the username and password according to your local MySQL installation.

For example:

private static final String USER = "my";
private static final String PASSWORD = "your_mysql_password";

---

## ⚙️ Requirements

Before running the project, install:

1. Java JDK 21
2. MySQL Server
3. Apache Tomcat 10.1+
4. Eclipse IDE for Enterprise Java and Web Developers
5. MySQL Connector/J
6. Jakarta Servlet API

---

## 🚀 How to Run the Project

### Step 1: Clone the Repository

git clone https://github.com/YOUR_USERNAME/JiraTaskManagementSystem.git

Then:

cd JiraTaskManagementSystem

Replace `YOUR_USERNAME` with your GitHub username.

---

### Step 2: Create the Database

Open MySQL Workbench or MySQL command line and execute the database SQL provided above.

Make sure the database name is:

Jirataskmanagement

---

### Step 3: Configure MySQL

Open:

src/main/java/com/jira/util/DBConnection.java

Update:

private static final String USER = "my";
private static final String PASSWORD = "my";

with your MySQL credentials.

---

### Step 4: Import into Eclipse

1. Open Eclipse.
2. Select **File → Import**.
3. Select **Existing Projects into Workspace**.
4. Select the cloned project folder.
5. Click **Finish**.
6. Add/configure Apache Tomcat 10.1+.
7. Add the project to the Tomcat server.
8. Clean and build the project.

---

### Step 5: Start Tomcat

Start the Tomcat server from Eclipse.

Open:

http://localhost:8080/JiraTaskManagementSystem/

The application will open the login page.

You can also directly open:

http://localhost:8080/JiraTaskManagementSystem/loginUser.jsp

---

## 🔑 Application Usage

### 1. Register

Open the registration page and enter:

- Name
- Email
- Password
- Role

Then click **Register**.

### 2. Login

Use the registered email and password.

### 3. Dashboard

After successful login, the user is redirected to the TaskFlow dashboard.

### 4. Create Task

Click:

Create Task

Enter:

- Task Title
- Description
- Status
- Priority
- Due Date

Then save the task.

### 5. Edit Task

Click the pencil/edit icon beside a task.

Modify the task details and click:

Save Changes

### 6. Delete Task

Click the trash/delete icon and confirm the deletion.

### 7. Logout

Click:

Logout

to end the session.

---

## 📁 Important Files

| File                       | Responsibility                |
| -------------------------- | ----------------------------- |
| `User.java`                | User model                    |
| `Task.java`                | Task model                    |
| `DBConnection.java`        | MySQL connection              |
| `UserDAO.java`             | User database operations      |
| `TaskDAO.java`             | Task database operations      |
| `RegisterUserServlet.java` | Registration controller       |
| `LoginUserServlet.java`    | Login controller              |
| `TaskListServlet.java`     | Retrieves and displays tasks  |
| `CreateTaskServlet.java`   | Creates tasks                 |
| `UpdateTaskServlet.java`   | Retrieves and updates tasks   |
| `DeleteTaskServlet.java`   | Deletes tasks                 |
| `LogoutServlet.java`       | Logs out the user             |
| `loginUser.jsp`            | Login UI                      |
| `registerUser.jsp`         | Registration UI               |
| `task-home.jsp`            | Dashboard UI                  |
| `create-task.jsp`          | Create task UI                |
| `update-task.jsp`          | Edit task UI                  |
| `style.css`                | Application styling           |
| `web.xml`                  | Web application configuration |

---

## 🔒 Security Notes

This project is intended as an academic/portfolio project.

The current implementation uses plain-text passwords in the database. For a production application, passwords should be securely hashed using a modern password-hashing algorithm such as BCrypt or Argon2.

Other production improvements could include:

- CSRF protection
- Input validation
- Output escaping
- Role-based authorization
- Secure session configuration
- Environment variables for database credentials
- Connection pooling
- Error logging instead of console output

---

## 🎯 Future Enhancements

Possible future improvements include:

- Role-based access control
- Admin dashboard
- User profile management
- Search and filter tasks
- Task categories
- Kanban board
- Drag-and-drop task management
- Task assignment to other users
- Comments
- Task attachments
- Notifications
- Pagination
- Password hashing
- REST API
- Deployment to a cloud server

---

## 📸 Project Highlights

The application provides a Jira-inspired task management interface with:

- Professional dashboard
- Responsive navigation sidebar
- Task statistics
- Status and priority badges
- Create task form
- Edit task form
- Delete confirmation
- Responsive task table
- User role display
- Session-based login

---

## 🤝 Contribution

This project was developed as a Java web development project by **Jayanth Jalli**.

Suggestions and improvements are welcome.

If you would like to contribute:

git fork

Create a new branch:

git checkout -b feature/new-feature

Commit your changes:

git add .
git commit -m "Add new feature"

Push the branch:

git push origin feature/new-feature

Then create a Pull Request.

---

## 📄 License

This project is available for educational and portfolio purposes.

---

## ⭐ Support

If you find this project useful, consider giving the repository a ⭐ on GitHub.

---

### © 2026 Jayanth Jalli
