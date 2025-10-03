# 🚀 SelfCare Tracker - Complete Setup Guide

This guide will walk you through setting up the SelfCare Tracker application step by step.

## Step 1: Install Prerequisites

### 1.1 Install Java Development Kit (JDK)

**Windows:**
1. Go to https://www.oracle.com/java/technologies/javase-downloads.html
2. Download JDK 8 or higher (JDK 11 recommended)
3. Run the installer and follow the setup wizard
4. Set JAVA_HOME environment variable:
   - Right-click \"This PC\" → Properties → Advanced System Settings
   - Click \"Environment Variables\"
   - Under System Variables, click \"New\"
   - Variable name: `JAVA_HOME`
   - Variable value: `C:\\Program Files\\Java\\jdk-11.0.x` (adjust path as needed)
   - Add `%JAVA_HOME%\\bin` to your PATH variable

**Verify Installation:**
```cmd
java -version
javac -version
```

### 1.2 Install MySQL Server

1. Go to https://dev.mysql.com/downloads/mysql/
2. Download MySQL Community Server 8.0+
3. Run the installer:
   - Choose \"Developer Default\" setup type
   - Set a root password (remember this!)
   - Complete the installation
4. Start MySQL service:
   - Windows: Services → MySQL80 → Start
   - Or use MySQL Workbench

**Verify Installation:**
```cmd
mysql -u root -p
# Enter your password when prompted
```

### 1.3 Install Apache Tomcat

1. Go to https://tomcat.apache.org/download-90.cgi
2. Download \"32-bit/64-bit Windows Service Installer\" or ZIP archive
3. If using installer:
   - Run the installer
   - Set installation directory (e.g., `C:\\Program Files\\Apache Software Foundation\\Tomcat 9.0`)
   - Choose ports (default: HTTP 8080, HTTPS 8443, AJP 8009)
   - Set administrator username/password
4. If using ZIP:
   - Extract to a directory (e.g., `C:\\tomcat`)
   - Set CATALINA_HOME environment variable to Tomcat directory

**Test Tomcat:**
1. Start Tomcat:
   - Windows Service: Services → Apache Tomcat → Start
   - Manual: Run `bin\\startup.bat` in Tomcat directory
2. Open browser: http://localhost:8080
3. You should see Tomcat welcome page

### 1.4 Install an IDE (Optional but Recommended)

**Option A: Eclipse IDE**
1. Go to https://www.eclipse.org/downloads/
2. Download \"Eclipse IDE for Enterprise Java Developers\"
3. Extract and run eclipse.exe
4. Choose workspace directory

**Option B: IntelliJ IDEA**
1. Go to https://www.jetbrains.com/idea/
2. Download Community Edition (free) or Ultimate (paid)
3. Install and run

## Step 2: Download MySQL JDBC Driver

1. Go to https://dev.mysql.com/downloads/connector/j/
2. Download \"Platform Independent\" ZIP archive
3. Extract the ZIP file
4. Find `mysql-connector-java-x.x.x.jar` file
5. Copy this JAR file to your project's `lib` folder

## Step 3: Setup the Database

### 3.1 Create Database Using Command Line

```sql
-- Connect to MySQL
mysql -u root -p

-- Create the database
CREATE DATABASE selfcare_db;

-- Use the database
USE selfcare_db;

-- Run the schema file
source C:/path/to/your/SelfCareTracker/database/schema.sql

-- Verify tables were created
SHOW TABLES;

-- Check sample data
SELECT * FROM users;
```

### 3.2 Create Database Using MySQL Workbench

1. Open MySQL Workbench
2. Click on your connection (Local instance MySQL80)
3. Enter your root password
4. Go to File → Open SQL Script
5. Navigate to your project folder and select `database/schema.sql`
6. Click the lightning bolt icon to execute
7. Check the \"Action Output\" panel for any errors
8. Refresh the schema panel to see your new tables

## Step 4: Configure the Application

### 4.1 Update Database Connection

1. Open your project in your IDE or text editor
2. Navigate to `src/com/selfcare/util/DBUtil.java`
3. Update the database connection details:

```java
private static final String URL = \"jdbc:mysql://localhost:3306/selfcare_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC\";
private static final String USER = \"root\";  // Your MySQL username
private static final String PASS = \"your_mysql_password_here\";  // Replace with your actual password
```

### 4.2 Add MySQL Driver to Classpath

**In Eclipse:**
1. Right-click your project → Properties
2. Go to \"Java Build Path\" → \"Libraries\" tab
3. Click \"Add External JARs\"
4. Browse and select the `mysql-connector-java-x.x.x.jar` file
5. Click \"Apply and Close\"

**In IntelliJ IDEA:**
1. File → Project Structure
2. Go to \"Libraries\" under \"Project Settings\"
3. Click \"+\" → \"Java\"
4. Browse and select the MySQL connector JAR
5. Click \"OK\"

**For Manual Deployment:**
- Copy the MySQL connector JAR to `TOMCAT_HOME/lib/` directory

## Step 5: Deploy and Run the Application

### 5.1 Using Eclipse IDE

1. **Setup Tomcat Server in Eclipse:**
   - Window → Preferences → Server → Runtime Environments
   - Click \"Add\" → Apache → Apache Tomcat v9.0
   - Browse to your Tomcat installation directory
   - Click \"Finish\"

2. **Deploy the Project:**
   - Right-click in \"Servers\" tab → New → Server
   - Select \"Apache Tomcat v9.0\"
   - Add your project to \"Configured\" side
   - Click \"Finish\"

3. **Run the Application:**
   - Right-click the server → Start
   - Wait for \"Server started\" message
   - Open browser: http://localhost:8080/SelfCareTracker

### 5.2 Using IntelliJ IDEA

1. **Configure Tomcat:**
   - Run → Edit Configurations
   - Click \"+\" → Tomcat Server → Local
   - Set Tomcat Home to your installation directory
   - In \"Deployment\" tab, click \"+\" → Artifact
   - Select your project WAR file
   - Set Application context to \"/SelfCareTracker\"

2. **Run the Application:**
   - Click the green \"Run\" button
   - Browser should open automatically to your application

### 5.3 Manual Deployment

1. **Build WAR File:**
   - Create a WAR file containing your project
   - Include all JSP files, CSS, JS, and compiled Java classes
   - Include WEB-INF folder with web.xml and lib folder

2. **Deploy to Tomcat:**
   - Copy your WAR file to `TOMCAT_HOME/webapps/`
   - Start Tomcat: `bin/startup.bat` (Windows) or `bin/startup.sh` (Linux/Mac)
   - Tomcat will automatically extract and deploy your WAR

3. **Access Application:**
   - Open browser: http://localhost:8080/YourWarFileName/

## Step 6: Test Your Installation

### 6.1 Access the Application

1. Open your web browser
2. Go to: http://localhost:8080/SelfCareTracker
3. You should see the SelfCare Tracker homepage

### 6.2 Test Registration

1. Click \"Sign Up\" or \"Create Account\"
2. Fill in the registration form:
   - Full Name: Test User
   - Email: test@example.com
   - Password: testpass123
3. Click \"Create My Account\"
4. You should be redirected to login page with success message

### 6.3 Test Login

1. Use the demo account or your new account:
   - **Demo Account**: demo@example.com / secret123
   - **Your Account**: test@example.com / testpass123
2. Click \"Sign In\"
3. You should be redirected to the dashboard

### 6.4 Test Core Features

1. **Add an Entry:**
   - Click \"Add Today's Entry\"
   - Fill in some test data
   - Click \"Save Entry\"

2. **Test Theme Toggle:**
   - Click the moon/sun icon in the navigation
   - Page should switch between light and dark themes

3. **Test Navigation:**
   - Try navigating between different sections
   - All links should work without errors

## Troubleshooting Common Issues

### Issue: \"java.lang.ClassNotFoundException: com.mysql.cj.jdbc.Driver\"

**Solution:**
- Ensure MySQL connector JAR is in your classpath
- For Tomcat, copy JAR to `TOMCAT_HOME/lib/`
- Restart Tomcat after adding the JAR

### Issue: \"Access denied for user 'root'@'localhost'\"

**Solution:**
- Check your MySQL password in `DBUtil.java`
- Ensure MySQL service is running
- Try connecting to MySQL directly: `mysql -u root -p`

### Issue: \"HTTP Status 404 - Not Found\"

**Solution:**
- Check if Tomcat is running: http://localhost:8080
- Verify your application is deployed
- Check the context path in your URL
- Look at Tomcat logs in `logs/catalina.out`

### Issue: \"HTTP Status 500 - Internal Server Error\"

**Solution:**
- Check Tomcat logs for detailed error messages
- Verify database connection is working
- Ensure all required JARs are in classpath
- Check for typos in configuration files

### Issue: Pages show but no styling (CSS not loading)

**Solution:**
- Check if CSS file path is correct in JSP files
- Ensure `WebContent/css/styles.css` exists
- Clear browser cache (Ctrl+F5)
- Check browser developer tools for 404 errors

### Issue: Database connection works but no data appears

**Solution:**
- Verify `schema.sql` was executed completely
- Check if tables were created: `SHOW TABLES;`
- Verify sample data exists: `SELECT * FROM users;`
- Check for SQL errors in application logs

## Next Steps

1. **Customize the Application:**
   - Modify CSS colors in `WebContent/css/styles.css`
   - Add your own logo or branding
   - Customize the database schema for additional fields

2. **Production Deployment:**
   - Use environment variables for database credentials
   - Enable SSL/HTTPS
   - Set up proper logging
   - Configure database connection pooling

3. **Add New Features:**
   - Follow the project structure in `src/com/selfcare/`
   - Add new model classes, DAOs, and servlets
   - Create corresponding JSP pages

4. **Security Enhancements:**
   - Implement stronger password policies
   - Add CSRF protection
   - Set up input validation and sanitization
   - Add rate limiting for API endpoints

Congratulations! 🎉 Your SelfCare Tracker application should now be running successfully. Start tracking your wellness journey!"