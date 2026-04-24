<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #eafaea; padding: 50px; text-align: center; }
        .container { max-width: 500px; background: white; padding: 30px; margin: auto; border-radius: 5px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h1 { color: #2e7d32; }
        p { font-size: 1.1em; color: #555; }
        .details { margin-top: 20px; text-align: left; background: #f9f9f9; padding: 20px; border-radius: 5px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Congratulations!</h1>
        <p>Welcome, you have successfully logged in.</p>
        
        <div class="details">
            <p><strong>Name:</strong> <s:property value="name" /></p>
            <p><strong>Mobile Number:</strong> <s:property value="mobile" /></p>
            <p><strong>Email ID:</strong> <s:property value="email" /></p>
        </div>
        
        <br>
        <a href="login.jsp" style="text-decoration: none; color: #2e7d32; font-weight: bold;">Back to Login</a>
    </div>
</body>
</html>
