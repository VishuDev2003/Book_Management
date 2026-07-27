<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mahalaxmi Book Store</title>
    <style>
        /* Global Styles */
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #74b9ff, #a29bfe); /* Gradient Background */
            color: #333;
            height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }

        header {
            text-align: center;
            max-width: 800px;
            padding: 20px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        h1 {
            font-size: 40px;
            color: #2c3e50;
            margin-bottom: 20px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            font-weight: 700;
        }

        h2 {
            font-size: 18px;
            color: #34495e;
            margin: 20px 0;
            font-style: italic;
            line-height: 1.6;
            text-align: center;
        }

        /* Button Styles */
        button {
            padding: 12px 30px;
            font-size: 18px;
            margin: 15px 10px;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s;
        }

        button:hover {
            background-color: #2980b9;
            transform: scale(1.05); /* Button hover effect */
        }

        button:active {
            background-color: #1f4a7b;
            transform: scale(1); /* Pressed state */
        }

        /* Media Queries */
        @media (max-width: 768px) {
            h1 {
                font-size: 32px;
            }

            h2 {
                font-size: 16px;
            }

            button {
                font-size: 16px;
                padding: 10px 20px;
            }
        }

    </style>
</head>
<body>

<header>
    <h1><b>Welcome to Mahalaxmi Book Store</b></h1>
    <hr>
    <h2>📚 Books are more than just ink on paper; they are gateways to different worlds 🌍, 
        time machines to the past and future ⏳, and companions in solitude 🌙.</h2>
    <div>
        <a href="Registration.jsp"><button>Register</button></a><br>
        <a href="Login2.jsp"><button>Login</button></a>
    </div>
</header>

</body>
</html>
