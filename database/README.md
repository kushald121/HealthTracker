# Self Care Tracker - Database Setup Instructions

## Prerequisites
1. MySQL Server (version 8.0 or higher recommended)
2. MySQL Workbench or command line access
3. Java Development Kit (JDK 8 or higher)
4. Apache Tomcat 9.0 or higher
5. MySQL Connector/J JAR file

## Database Setup Steps

### 1. Install MySQL Server
- Download and install MySQL Server from https://dev.mysql.com/downloads/mysql/
- Set up root password during installation
- Start MySQL service

### 2. Create Database
```bash
# Connect to MySQL
mysql -u root -p

# Run the schema file
source /path/to/your/project/database/schema.sql
```

OR

```bash
# Import schema directly
mysql -u root -p < database/schema.sql
```

### 3. Configure Database Connection
Update the database connection details in:
`src/com/selfcare/util/DBUtil.java`

```java
// Update these values according to your setup
private static final String URL = "jdbc:mysql://localhost:3306/selfcare_db";
private static final String USER = "root";  // or your MySQL username
private static final String PASS = "your_password_here";  // your MySQL password
```

### 4. Download MySQL Connector
1. Download MySQL Connector/J from: https://dev.mysql.com/downloads/connector/j/
2. Extract the JAR file (mysql-connector-java-x.x.x.jar)
3. Place it in your project's `lib` folder
4. Add to classpath in your IDE or copy to Tomcat's lib folder

### 5. Test Database Connection
Run a simple test to verify your database connection works:

```sql
-- Test query
SELECT COUNT(*) FROM users;
```

## Database Schema Overview

### Core Tables:
- **users**: User account information with preferences
- **entries**: Daily self-care tracking entries (enhanced)
- **goals**: Personal goals with target values
- **streaks**: Activity streak tracking
- **reminders**: Notification reminders
- **achievements**: User achievements and badges
- **custom_activities**: User-defined activities
- **custom_activity_entries**: Entries for custom activities

### New Features Supported:
1. **Goal Setting**: Track progress toward personal targets
2. **Streak Tracking**: Monitor consecutive days of activities
3. **Custom Activities**: Add personalized tracking items
4. **Achievements**: Gamification with badges and points
5. **Reminders**: Scheduled notifications
6. **Enhanced Metrics**: Energy, stress, and productivity levels
7. **Theme Support**: Dark/light mode preferences

## Sample Data
The schema includes sample data for testing:
- Demo user: demo@example.com / password: secret123
- Sample goals, reminders, and custom activities

## Troubleshooting

### Common Issues:
1. **Connection refused**: Check if MySQL service is running
2. **Access denied**: Verify username/password in DBUtil.java
3. **Database not found**: Ensure schema.sql was executed successfully
4. **Driver not found**: Verify MySQL Connector JAR is in classpath

### Verification Queries:
```sql
-- Check if tables were created
SHOW TABLES;

-- Verify sample data
SELECT * FROM users;
SELECT * FROM goals;
SELECT * FROM streaks;
```

## Security Notes
- Change default passwords in production
- Use environment variables for database credentials
- Enable SSL for database connections in production
- Regularly backup your database