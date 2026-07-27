<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Page</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #e6f7ff;
            text-align: center;
            padding: 20px;
        }

        h1 {
            color: #333;
        }

        form {
            background-color: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            width: 320px;
            margin: 0 auto;
        }

        input {
            padding: 12px;
            margin: 10px 0;
            width: 100%;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
        }

        input:focus {
            border-color: #3498db;
            outline: none;
        }

        button {
            padding: 10px 20px;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            width: 100%;
        }

        button:hover {
            background-color: #2980b9;
        }

        a {
            color: #3498db;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

    <!-- ✅ ONLY IMPORTANT FIX HERE -->
    <form action="/Vishvesh/bossGreen" method="POST">

        <h1>Welcome to the Registration Page</h1>

        <input type="text" name="username" placeholder="Enter Name" required>

        <input type="password" name="userpass" placeholder="Enter Password" required>

        <input type="email" name="useremail" placeholder="Enter Email" required>

        <input type="text" name="usergender" placeholder="Enter Gender" required>

        <button type="submit">Submit</button>

        <br><br>

        <a href="Login2.jsp"><b>Login</b></a>
    </form>

</body>
</html>