# Tutedude Login Application

A simple web application demonstrating login functionality using JSP, Servlets, and session management.

## Features

- User authentication with default credentials
- Session management after login
- Welcome page displaying username and session information
- Logout functionality with session cleanup
- Responsive design with modern UI
- Error handling for invalid credentials

## Default Credentials

- **Username:** Tutedude
- **Password:** password

## Project Structure

```
LoginAppAssignment/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── tutedude/
│       │           └── servlet/
│       │               ├── LoginServlet.java
│       │               └── LogoutServlet.java
│       └── webapp/
│           ├── WEB-INF/
│           │   └── web.xml
│           ├── index.jsp
│           ├── login.jsp
│           └── welcome.jsp
├── pom.xml
└── README.md
```

## Setup Instructions

### Prerequisites

- Java 11 or higher
- Maven 3.6 or higher
- Apache Tomcat 9.0 or higher (or any servlet container)

### Building the Project

1. Clone or download the project
2. Navigate to the project directory
3. Build the project using Maven:

```bash
mvn clean compile
mvn package
```

### Deployment

#### Option 1: Using Tomcat Maven Plugin

```bash
mvn tomcat7:run
```

The application will be available at: `http://localhost:8080/tutedude-login`

#### Option 2: Manual Deployment

1. Build the WAR file:
   ```bash
   mvn clean package
   ```

2. Copy the generated WAR file (`target/tutedude-login-app.war`) to your Tomcat `webapps` directory

3. Start Tomcat server

4. Access the application at: `http://localhost:8080/tutedude-login-app`

## Usage

1. **Access the Application:** Navigate to the application URL
2. **Login:** Use the default credentials (Tutedude/password)
3. **Welcome Page:** After successful login, you'll see the welcome page with your username
4. **Logout:** Click the logout button to end your session

## Application Flow

1. **index.jsp** - Entry point that checks session and redirects accordingly
2. **login.jsp** - Login form with default credentials pre-filled
3. **LoginServlet** - Handles authentication and session creation
4. **welcome.jsp** - Protected page showing user information
5. **LogoutServlet** - Handles session cleanup and logout

## Session Management

- Sessions are automatically created upon successful login
- Session timeout is set to 30 minutes
- Session attributes include username and login time
- Sessions are properly invalidated during logout

## Security Features

- Session-based authentication
- Protected pages check for valid sessions
- Automatic redirection for unauthorized access
- Session timeout for security
- HTTP-only cookies for session tracking

## Customization

To modify the default credentials, edit the constants in `LoginServlet.java`:

```java
private static final String DEFAULT_USERNAME = "YourUsername";
private static final String DEFAULT_PASSWORD = "YourPassword";
```

## Technologies Used

- Java Servlets 4.0
- JSP (JavaServer Pages)
- HTML5 & CSS3
- Maven for build management
- Apache Tomcat (servlet container)

## Browser Compatibility

- Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)

## Troubleshooting

### Common Issues

1. **404 Error:** Ensure the WAR file is properly deployed and Tomcat is running
2. **Session Issues:** Clear browser cookies and restart the application
3. **Build Errors:** Verify Java and Maven versions are correct

### Logs

Check Tomcat logs for detailed error information:
- Login attempts are logged to console
- Session creation and destruction events are logged

## Future Enhancements

- Database integration for user management
- Password encryption
- Remember me functionality
- User registration
- Role-based access control
- CAPTCHA for security
- Password reset functionality

## License

This project is created for educational purposes.
