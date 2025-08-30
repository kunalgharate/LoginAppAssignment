<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome - Tutedude</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 600px;
            margin: 0 auto;
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .header {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
        }
        .welcome-message {
            background-color: #e8f5e8;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border-left: 4px solid #4CAF50;
        }
        .user-info {
            background-color: #f0f8ff;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border-left: 4px solid #2196F3;
        }
        .logout-btn {
            background-color: #f44336;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            text-decoration: none;
            display: inline-block;
        }
        .logout-btn:hover {
            background-color: #da190b;
        }
        .content {
            margin: 20px 0;
            line-height: 1.6;
        }
    </style>
</head>
<body>
    <%
        // Check if user is logged in
        String username = (String) session.getAttribute("username");
        if (username == null) {
            response.sendRedirect("login.jsp");
            return;
        }
    %>
    
    <div class="container">
        <div class="header">
            <h1>Welcome to Tutedude Platform</h1>
        </div>
        
        <div class="welcome-message">
            <h2>🎉 Login Successful!</h2>
            <p>You have successfully logged into your account.</p>
        </div>
        
        <div class="user-info">
            <h3>User Information</h3>
            <p><strong>Username:</strong> <%= username %></p>
            <p><strong>Session ID:</strong> <%= session.getId() %></p>
            <p><strong>Login Time:</strong> <%= new java.util.Date() %></p>
        </div>
        
        <div class="content">
            <h3>What you can do here:</h3>
            <ul>
                <li>Access your dashboard</li>
                <li>View your courses</li>
                <li>Check your progress</li>
                <li>Update your profile</li>
                <li>Connect with other students</li>
            </ul>
            
            <p>Thank you for choosing Tutedude for your learning journey!</p>
        </div>
        
        <div style="text-align: center; margin-top: 30px;">
            <a href="LogoutServlet" class="logout-btn">Logout</a>
        </div>
    </div>
</body>
</html>
