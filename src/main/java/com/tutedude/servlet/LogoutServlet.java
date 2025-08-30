package com.tutedude.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * LogoutServlet handles user logout and session cleanup
 */
@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    public LogoutServlet() {
        super();
    }

    /**
     * Handles GET requests - processes logout
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        processLogout(request, response);
    }

    /**
     * Handles POST requests - processes logout
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        processLogout(request, response);
    }
    
    /**
     * Processes the logout operation
     */
    private void processLogout(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get current session
        HttpSession session = request.getSession(false);
        
        if (session != null) {
            // Get username for logging
            String username = (String) session.getAttribute("username");
            String sessionId = session.getId();
            
            // Invalidate the session
            session.invalidate();
            
            // Log successful logout
            System.out.println("User '" + username + "' logged out successfully. Session ID: " + sessionId + " invalidated.");
        }
        
        // Redirect to login page
        response.sendRedirect("login.jsp");
    }
}
