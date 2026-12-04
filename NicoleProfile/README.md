# Student Profile Management System (CSC584 Assignment 2)

## Student Information
- Student Name: [NICOLE DEVUNG ALLEN]
- Student ID: [2024252008]

## Project Description
A Java web application developed using HTML, Java Servlet, JavaBean, JDBC, JSP and MySQL. The application stores student profile information in the `StudentProfilesDB` database and follows the Model-View-Controller (MVC) concept.

## Implemented Features
- Add a student profile and save it to MySQL.
- Display the profile after it has been saved successfully.
- View all student profiles stored in the database.
- Search profiles by student ID or name.

## Technologies
- NetBeans 8.2
- JDK 8
- Apache Tomcat 8.x
- MySQL
- MySQL Connector/J 8.0.x

## Setup Instructions
1. Create the database and table by running `database.sql` in MySQL Workbench.
2. Add the MySQL Connector/J 8.0.x JAR to the project's Libraries in NetBeans.
3. In `src/java/com/mycompany/nicoleprofile/DBConnection.java`, replace `YOUR_MYSQL_PASSWORD` with the password for your MySQL account. Update the username if necessary.
4. Confirm that MySQL is running.
5. Open the project in NetBeans, Clean and Build, then Run using Apache Tomcat.
6. Open the application and test adding, viewing and searching profiles.

## Screenshots
Add screenshots of the home form, successful profile submission, all profiles page and search results here before submission.

### 1. Homepage
![Homepage](screenshot/homepage.png)

### 2. Successful Profile Submission
![Profile Success](screenshot/profileSuccess.png)

### 3. View All Profiles
![View Profiles](screenshot/viewProfile.png)

### 4. Search Results
![Search Results](screenshot/searchProfile.png)
