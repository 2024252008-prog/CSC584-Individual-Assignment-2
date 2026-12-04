CSC584 Individual Assignment 2 - Setup Notes

1. Open the NicoleProfile project in NetBeans 8.2.
2. Run database.sql in MySQL Workbench.
3. Add the MySQL Connector/J 8.0.x JAR to the project:
   Right-click Libraries > Add JAR/Folder > select mysql-connector-java-8.0.x.jar.
4. Open src/java/com/mycompany/nicoleprofile/DBConnection.java.
5. Replace YOUR_MYSQL_PASSWORD with your actual MySQL root password.
6. Ensure MySQL is running, then Clean and Build the project.
7. Run the project using Apache Tomcat.
8. Test adding a profile, viewing all profiles, and searching by student ID or name.

The project uses javax.servlet APIs and is intended for the existing Tomcat 8.x setup.
The servlet URL mapping is /NewServlet.

Implemented features:
- Add and save student profile to MySQL
- Display successfully saved profile
- View all stored profiles
- Search profiles by student ID or name
