# Medi Home – Hospital Management System

Medi Home is a Java-based web application developed to simplify hospital management activities. It provides separate modules for Admin, Doctor, and Patient to manage doctor details, patient information, and appointments efficiently.

## Technologies Used

- **Frontend:** HTML, CSS, Bootstrap, JavaScript, JSP
- **Backend:** Java, Servlets, JDBC
- **Database:** MySQL
- **Server:** Apache Tomcat 10.1
- **IDE:** Eclipse
- **Build Tool:** Maven

## Features

- **Admin:** Login, dashboard, add and manage doctors, view patients and appointments.
- **Doctor:** Login, view assigned appointments, access patient details, update appointment status, and manage profile.
- **Patient:** Registration, login, book appointments, view appointment history, and change password.

## Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/your-username/your-repository-name.git
```

Import the project into Eclipse using **File → Import → Existing Maven Projects**.

### 2. MySQL Database Setup

1. Install and start MySQL Server.
2. Open MySQL Workbench or phpMyAdmin.
3. Create a database for the project:

```sql
CREATE DATABASE medihome;
```

4. Import the project's SQL file if provided. Otherwise, create the required tables for users, doctors, specialists, and appointments.
5. Update the database credentials in `DBConnect.java`:

```java
DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/medihome",
    "root",
    "your_password"
);
```

### 3. Apache Tomcat Server Setup

1. Download and install **Apache Tomcat 10.1**.
2. In Eclipse, open **Window → Show View → Servers**.
3. Click **Create a new server**.
4. Select **Apache → Tomcat v10.1 Server**.
5. Browse and select your Tomcat installation directory.
6. Add the Medi Home project to the server.
7. Right-click the project and select **Run As → Run on Server**.

### 4. Run the Application

Open your browser and visit:

```text
http://localhost:8080/Hospital_Management_System/
```

## Project Modules

- Admin Module
- Doctor Module
- Patient Module
- Appointment Management
- Doctor Management
- Database Management




