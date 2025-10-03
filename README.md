# 🌱 SelfCare Tracker - Personal Wellness Journey

A comprehensive Java web application for tracking daily self-care habits, setting wellness goals, building streaks, and monitoring your overall health and wellness journey.

## ✨ Features

### Core Tracking
- **Daily Entries**: Track water intake, sleep hours, exercise minutes, meditation time, and mood
- **Enhanced Metrics**: Monitor energy levels, stress levels, and productivity scores (1-10 scale)
- **Smart Analytics**: Automatic wellness score calculation based on all tracked metrics

### Advanced Features
- **Goal Setting**: Create and track personalized wellness goals with progress monitoring
- **Streak Tracking**: Build momentum with streak counters for different activities
- **Custom Activities**: Add and track personalized activities beyond the core metrics
- **Achievement System**: Earn badges and points for reaching milestones
- **Smart Reminders**: Set up customizable reminders for different activities
- **Analytics Dashboard**: Visual insights with charts and progress tracking

### User Experience
- **Modern UI/UX**: Clean, responsive design with dark/light theme support
- **Interactive Charts**: Real-time progress visualization with HTML5 Canvas
- **Form Validation**: Client-side validation with helpful error messages
- **Mobile Responsive**: Works seamlessly on desktop, tablet, and mobile devices
- **Accessibility**: Keyboard navigation and screen reader friendly

## 🏗️ Technology Stack

### Backend
- **Java 8+**: Core application logic
- **JSP & Servlets**: Web presentation and request handling
- **MySQL 8.0+**: Database for data persistence
- **JDBC**: Database connectivity
- **Apache Tomcat 9.0+**: Application server

### Frontend
- **HTML5**: Semantic markup
- **CSS3**: Modern styling with CSS custom properties and flexbox
- **JavaScript ES6+**: Interactive features and client-side logic
- **Canvas API**: Charts and data visualization

### Security
- **Password Hashing**: SHA-256 hashing for secure password storage
- **Session Management**: Secure session handling
- **SQL Injection Prevention**: Prepared statements for database queries

## 📁 Project Structure

```
SelfCareTracker/
├── database/
│   ├── schema.sql              # Database schema and sample data
│   └── README.md               # Database setup instructions
├── docs/
│   └── API_Documentation.md    # API documentation
├── lib/
│   └── mysql-connector-java-*.jar  # MySQL JDBC driver
├── src/com/selfcare/
│   ├── dao/                    # Data Access Objects
│   │   ├── UserDAO.java
│   │   ├── EntryDAO.java
│   │   ├── GoalDAO.java
│   │   └── StreakDAO.java
│   ├── model/                  # Entity classes
│   │   ├── User.java
│   │   ├── Entry.java
│   │   ├── Goal.java
│   │   ├── Streak.java
│   │   ├── Reminder.java
│   │   ├── Achievement.java
│   │   └── CustomActivity.java
│   ├── servlet/                # Request handlers
│   │   ├── AuthServlet.java
│   │   └── EntryServlet.java
│   ├── util/                   # Utility classes
│   │   ├── DBUtil.java
│   │   └── HashUtil.java
│   ├── service/                # Business logic layer
│   ├── controller/             # Additional controllers
│   ├── dto/                    # Data Transfer Objects
│   ├── filter/                 # Request filters
│   └── listener/               # Event listeners
└── WebContent/
    ├── css/
    │   └── styles.css          # Modern responsive CSS framework
    ├── js/
    │   └── app.js              # Interactive JavaScript features
    ├── images/                 # Static images
    ├── icons/                  # Icon assets
    ├── WEB-INF/
    │   └── web.xml             # Web application configuration
    ├── *.jsp                   # JSP pages with enhanced UI
    └── index.jsp               # Landing page
```

## 🚀 Getting Started

### Prerequisites

1. **Java Development Kit (JDK) 8 or higher**
   - Download from [Oracle](https://www.oracle.com/java/technologies/javase-downloads.html) or [OpenJDK](https://openjdk.java.net/)
   - Verify installation: `java -version`

2. **Apache Tomcat 9.0 or higher**
   - Download from [Apache Tomcat](https://tomcat.apache.org/download-90.cgi)
   - Extract to a directory (e.g., `C:\\tomcat` or `/opt/tomcat`)

3. **MySQL Server 8.0 or higher**
   - Download from [MySQL](https://dev.mysql.com/downloads/mysql/)
   - Install and start the MySQL service
   - Note down the root password

4. **IDE (recommended)**
   - Eclipse IDE for Enterprise Java Developers
   - IntelliJ IDEA Ultimate
   - Visual Studio Code with Java extensions

### Installation Steps

#### 1. Clone or Download the Project
```bash
# If using Git
git clone <repository-url>
cd SelfCareTracker

# Or download and extract the ZIP file
```

#### 2. Database Setup

**Option A: Using MySQL Command Line**
```bash
# Connect to MySQL
mysql -u root -p

# Run the schema file
source /path/to/SelfCareTracker/database/schema.sql

# Or import directly
mysql -u root -p < database/schema.sql
```

**Option B: Using MySQL Workbench**
1. Open MySQL Workbench
2. Connect to your MySQL server
3. File → Open SQL Script → Select `database/schema.sql`
4. Execute the script

#### 3. Configure Database Connection

Edit `src/com/selfcare/util/DBUtil.java`:
```java
private static final String URL = \"jdbc:mysql://localhost:3306/selfcare_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC\";
private static final String USER = \"root\";  // Your MySQL username
private static final String PASS = \"your_password_here\";  // Your MySQL password
```

#### 4. Add MySQL Connector JAR

1. Download MySQL Connector/J from [MySQL Downloads](https://dev.mysql.com/downloads/connector/j/)
2. Extract the JAR file (e.g., `mysql-connector-java-8.0.33.jar`)
3. Copy it to your project's `lib` folder
4. Add to your IDE's classpath or copy to Tomcat's `lib` directory

#### 5. IDE Setup

**For Eclipse:**
1. File → Import → Existing Projects into Workspace
2. Select the SelfCareTracker folder
3. Right-click project → Properties → Java Build Path → Libraries → Add External JARs
4. Add the MySQL connector JAR
5. Right-click project → Properties → Project Facets → Enable \"Dynamic Web Module\"

**For IntelliJ IDEA:**
1. File → Open → Select the SelfCareTracker folder
2. File → Project Structure → Libraries → + → Java → Add MySQL connector JAR
3. Configure Tomcat: Run → Edit Configurations → + → Tomcat Server → Local

#### 6. Deploy and Run

**Using IDE:**
1. Configure Tomcat server in your IDE
2. Add the project to Tomcat
3. Start the server
4. Open browser: `http://localhost:8080/SelfCareTracker`

**Manual Deployment:**
1. Build the project into a WAR file
2. Copy the WAR file to Tomcat's `webapps` directory
3. Start Tomcat: `bin/startup.sh` (Linux/Mac) or `bin/startup.bat` (Windows)
4. Access the application: `http://localhost:8080/SelfCareTracker`

### 7. Test the Application

1. Open browser and navigate to `http://localhost:8080/SelfCareTracker`
2. Click \"Sign Up\" to create a new account or use the demo account:
   - **Email**: `demo@example.com`
   - **Password**: `secret123`

## 📱 Usage Guide

### Getting Started
1. **Create Account**: Sign up with your email and password
2. **Add First Entry**: Track your daily activities (water, sleep, exercise, etc.)
3. **Set Goals**: Create personalized wellness goals
4. **Build Streaks**: Maintain consistent daily habits
5. **View Analytics**: Monitor your progress with visual insights

### Key Features

#### Daily Tracking
- Log water intake (ml), sleep hours, exercise minutes, meditation time
- Rate your mood, energy level, stress level, and productivity
- Add personal notes and observations

#### Goal Management
- Set SMART goals for different wellness areas
- Track progress with visual indicators
- Get motivated with achievement badges

#### Analytics Dashboard
- View wellness scores and trends
- Monitor streak progress
- Analyze patterns and insights

#### Customization
- Switch between light and dark themes
- Set up personalized reminders
- Add custom activities for tracking

## 🎨 Customization

### Themes
The application supports light and dark themes. Users can toggle between themes using the theme button in the navigation bar. Theme preference is saved in local storage.

### Custom CSS Variables
The CSS framework uses custom properties for easy theming:

```css
:root {
  --primary-color: #6366f1;
  --success-color: #10b981;
  --danger-color: #ef4444;
  /* ... more variables */
}
```

### Adding New Features

1. **New Model**: Create entity class in `src/com/selfcare/model/`
2. **Database Changes**: Update `database/schema.sql`
3. **DAO Layer**: Add data access methods in `src/com/selfcare/dao/`
4. **Servlet/Controller**: Handle requests in `src/com/selfcare/servlet/`
5. **Frontend**: Create/update JSP pages in `WebContent/`

## 🐛 Troubleshooting

### Common Issues

#### Database Connection Failed
- **Check MySQL Service**: Ensure MySQL is running
- **Verify Credentials**: Check username/password in `DBUtil.java`
- **Port Configuration**: Default MySQL port is 3306
- **Firewall**: Ensure port 3306 is not blocked

#### ClassNotFoundException: MySQL Driver
- **JAR Location**: Ensure MySQL connector JAR is in classpath
- **Tomcat Lib**: Copy JAR to `TOMCAT_HOME/lib/` directory
- **Build Path**: Add JAR to project build path in IDE

#### 404 Error - Page Not Found
- **Context Path**: Check if accessing correct URL
- **Deployment**: Ensure WAR is properly deployed
- **Tomcat Status**: Verify Tomcat is running
- **Port Conflict**: Check if port 8080 is available

#### Session Timeout
- **Session Configuration**: Check `web.xml` session timeout settings
- **Browser Cookies**: Ensure cookies are enabled
- **HTTPS**: Check secure cookie settings if using HTTPS

### Debugging Tips

1. **Check Logs**: Review Tomcat logs in `logs/catalina.out`
2. **Database Query**: Test SQL queries directly in MySQL
3. **Browser Console**: Check for JavaScript errors
4. **Network Tab**: Monitor HTTP requests and responses

## 🤝 Contributing

We welcome contributions! Here's how you can help:

### Types of Contributions
- **Bug Reports**: Report issues with detailed steps to reproduce
- **Feature Requests**: Suggest new features or improvements
- **Code Contributions**: Submit pull requests with bug fixes or new features
- **Documentation**: Improve documentation and guides
- **Testing**: Help test the application on different platforms

### Development Setup
1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Make your changes and test thoroughly
4. Commit with clear messages: `git commit -m \"Add feature description\"`
5. Push to your fork: `git push origin feature-name`
6. Submit a pull request

### Code Style Guidelines
- **Java**: Follow standard Java conventions
- **JSP**: Use proper indentation and semantic HTML
- **CSS**: Use CSS custom properties for theming
- **JavaScript**: Use modern ES6+ features
- **Comments**: Add meaningful comments for complex logic

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Icons and emojis for visual enhancement
- Modern CSS techniques for responsive design
- Java community for best practices and patterns
- Open source libraries and frameworks used

## 📞 Support

If you encounter any issues or have questions:

1. **Check Documentation**: Review this README and database setup guide
2. **Search Issues**: Look for similar problems in the issues section
3. **Create Issue**: Submit a detailed bug report or feature request
4. **Community**: Join discussions and help others

---

**Happy tracking! 🌱 Take care of yourself, one day at a time.**"