<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Basic EJB Banking</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            margin-top: 100px;
        }
        .container {
            display: inline-block;
            text-align: left;
            border: 1px solid #ccc;
            padding: 30px;
            border-radius: 8px;
            background-color: #f9f9f9;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .error {
            color: red;
            font-weight: bold;
        }
        .success {
            color: green;
            font-weight: bold;
        }
        form {
            margin-top: 20px;
        }
        input, select, button {
            margin: 8px 0;
            padding: 8px;
            width: 100%;
            box-sizing: border-box;
            display: block;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>EJB Banking Transactions</h2>
        
        <% if (request.getAttribute("error") != null) { %>
            <p class="error"><%= request.getAttribute("error") %></p>
        <% } %>
        
        <% if (request.getAttribute("message") != null) { %>
            <p class="success"><%= request.getAttribute("message") %></p>
        <% } %>

        <h3>Available Balance: $<%= request.getAttribute("balance") != null ? String.format("%.2f", (Double)request.getAttribute("balance")) : "0.00" %></h3>

        <form action="bank" method="post">
            <select name="action" required>
                <option value="deposit">Deposit</option>
                <option value="withdraw">Withdraw</option>
            </select>
            <input type="number" name="amount" step="0.01" min="0.01" placeholder="Enter amount" required>
            <button type="submit">Process Transaction</button>
        </form>
    </div>
</body>
</html>