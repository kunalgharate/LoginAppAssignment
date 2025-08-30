package com.tutedude.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * LoginServlet handles user authentication and session management
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Default credentials
    private static final String DEFAULT_USERNAME = "Tutedude";
    private static final String DEFAULT_PASSWORD = "password";
    
    public LoginServlet() {
        super();
    }

    /**
     * Handles GET requests - redirects to login page
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }

    /**
     * Handles POST requests - processes login authentication
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get username and password from request
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        // Validate input parameters
        if (username == null || password == null || 
            username.trim().isEmpty() || password.trim().isEmpty()) {
            
            // Redirect back to login with error
            response.sendRedirect("login.jsp?error=1");
            return;
        }
        
        // Authenticate user
        if (authenticateUser(username.trim(), password)) {
            // Authentication successful
            
            // Get or create session
            HttpSession session = request.getSession(true);
            
            // Set session attributes
            session.setAttribute("username", username.trim());
            session.setAttribute("loginTime", new java.util.Date());
            
            // Set session timeout (30 minutes)
            session.setMaxInactiveInterval(30 * 60);
            
            // Log successful login
            System.out.println("User '" + username + "' logged in successfully. Session ID: " + session.getId());
            
            // Redirect to welcome page
            response.sendRedirect("welcome.jsp");
            
        } else {
            // Authentication failed
            System.out.println("Failed login attempt for username: " + username);
            
            // Redirect back to login with error parameter
            response.sendRedirect("login.jsp?error=1");
        }
    }
    
    /**
     * Authenticates user credentials
     * @param username The username to authenticate
     * @param password The password to authenticate
     * @return true if authentication is successful, false otherwise
     */
    private boolean authenticateUser(String username, String password) {
        // Simple authentication against default credentials
        // In a real application, this would check against a database
        return DEFAULT_USERNAME.equals(username) && DEFAULT_PASSWORD.equals(password);
    }
}
