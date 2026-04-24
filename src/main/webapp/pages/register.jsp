<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Register</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(orange, olive, yellow);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        form {
            background: white;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            width: 350px;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }

        .input-field {
            display: flex;
            flex-direction: column;
            margin-bottom: 15px;
        }

        .input-field label {
            margin-bottom: 5px;
            color: #555;
            font-size: 14px;
        }

        .input-field input {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            outline: none;
            transition: 0.3s;
        }

        .input-field input:focus {
            border-color: #11ff00;
            box-shadow: 0 0 5px rgba(79, 172, 254, 0.5);
        }

        button {
            width: 100%;
            padding: 10px;
            background: #ff9100;
            border: none;
            border-radius: 6px;
            color: white;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #007bff;
        }

        .error {
            color: #ffaa00;
            text-align: center;
            margin-bottom: 10px;
        }
    </style>
</head>

<body>

<%
    // Retrieve error message from request (set by servlet)
    String errorMessage = (String) request.getAttribute("error");
%>

<form method="post" action="register">

    <h2>Register</h2>

    <!-- Show error message -->
    <% if(errorMessage != null){ %>
    <div class="error"><%= errorMessage %></div>
    <% } %>

    <div class="input-field">
        <label>Full Name</label>
        <input type="text" name="fullname" placeholder="Enter your name">
    </div>

    <div class="input-field">
        <label>Email</label>
        <input type="email" name="email" placeholder="Enter your email">
    </div>

    <div class="input-field">
        <label>Password</label>
        <input type="password" name="password" placeholder="Enter password">
    </div>

    <button type="submit">Register</button>

</form>

</body>
</html>