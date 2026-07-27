<%@ page import="boss.Beanf" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Welcome</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f4f5;
            text-align: center;
            padding: 20px;
        }
        header h1 {
            color: #333;
        }
        .container {
            background-color: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            max-width: 800px;
            margin: 0 auto;
        }
        button {
            padding: 10px 20px;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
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
        h4 {
            color: #555;
            line-height: 1.6;
        }
        hr {
            border: 0;
            height: 1px;
            background-color: #ddd;
        }
        .logout-button {
            position: absolute;
            right: 20px;
            top: 20px;
        }
    </style>
</head>
<body>
    <div class="logout-button">
        <a href="logoutbnd.jsp"><button>Logout</button></a>
    </div>
    <div class="container">
        <header>
            <h1><b>Welcome to <u>Mahalaxmibooks.com</u></b></h1>
            <br>
            <hr>
        </header>
        <p>Dear Young Readers and Parents,</p>
        <br>
        <h4>"Welcome to Mahalaxmi Book Store, where every book tells a story, 
        and every reader finds a home. Nestled in the heart of our community,
         our bookstore is more than just a place to buy books; it's a sanctuary
          for book lovers, a hub for curious minds, and a cozy retreat for all who 
          seek the magic of reading. Whether you're in search of timeless classics,
           contemporary bestsellers, or hidden gems, our carefully curated collection 
           has something for everyone. Join us in celebrating the joy of reading and let
            us help you discover your next great adventure."</h4>
        <br>
        <a href="BookList.jsp">Click Here To See Books</a>
    </div>
</body>
</html>
