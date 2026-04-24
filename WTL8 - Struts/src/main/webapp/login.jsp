<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login Page</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f9; padding: 50px; }
        .container { max-width: 400px; background: white; padding: 20px; margin: auto; border-radius: 5px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h2 { text-align: center; color: #333; }
        .errorMessage { color: red; font-size: 0.9em; margin-bottom: 10px; }
        .row { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
        input[type="text"], input[type="password"] { width: 100%; padding: 8px; box-sizing: border-box; }
        input[type="submit"] { width: 100%; padding: 10px; background-color: #5cb85c; color: white; border: none; cursor: pointer; border-radius: 3px; }
        input[type="submit"]:hover { background-color: #4cae4c; }
    </style>
</head>
<body>
    <div class="container">
        <h2>User Login</h2>
        
        <!-- Struts will automatically insert global action errors here if any, but field errors appear next to tags -->
        <s:actionerror theme="simple" cssClass="errorMessage" />
        
        <s:form action="loginAction" method="post" theme="simple">
            <div class="row">
                <label for="name">Name:</label>
                <s:textfield name="name" id="name" />
                <s:fielderror fieldName="name" cssClass="errorMessage" />
            </div>
            
            <div class="row">
                <label for="mobile">Mobile Number:</label>
                <s:textfield name="mobile" id="mobile" />
                <s:fielderror fieldName="mobile" cssClass="errorMessage" />
            </div>
            
            <div class="row">
                <label for="email">Email ID:</label>
                <s:textfield name="email" id="email" />
                <s:fielderror fieldName="email" cssClass="errorMessage" />
            </div>
            
            <div class="row">
                <s:submit value="Login" />
            </div>
        </s:form>
    </div>
</body>
</html>
