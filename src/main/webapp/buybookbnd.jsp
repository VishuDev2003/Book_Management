<%@page import="Book.B_Bean"%>
<%@page import="org.hibernate.cfg.Configuration"%>
<%@page import="org.hibernate.SessionFactory"%>
<%@page import="org.hibernate.Session"%>
<%@page import="org.hibernate.Transaction"%>
<%@page import="java.util.List"%>
<%@page import="org.hibernate.Criteria"%>
<%@ page import="org.hibernate.criterion.Restrictions" %>
<%@page import="javax.servlet.http.HttpSession"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Purchase</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
            color: #333;
        }

        .container {
            max-width: 800px;
            margin: 50px auto;
            padding: 30px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        h2 {
            color: #2c3e50;
        }

        .book-details {
            background-color: #ecf0f1;
            padding: 20px;
            margin: 20px 0;
            border-radius: 8px;
        }

        h3, h4 {
            color: #34495e;
        }

        .button {
            background-color: #3498db;
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-transform: uppercase;
            font-size: 16px;
            margin: 10px; /* Adds space between buttons */
        }

        .button:hover {
            background-color: #2980b9;
        }

        .button-container {
            display: flex;
            justify-content: center; /* Center-aligns the buttons */
            gap: 20px; /* Space between the buttons */
        }

        .logout {
            position: absolute;
            top: 10px;
            right: 30px;
            background-color: #3498db;
            padding: 10px 20px;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-size: 16px;
        }

        .logout:hover {
            background-color: #2980b9;
        }

        @media (max-width: 600px) {
            .container {
                padding: 15px;
                margin: 20px;
            }

            .button {
                padding: 10px 20px;
                font-size: 14px;
            }
        }
    </style>
</head>
<body>

<% 
    HttpSession hs = request.getSession();
    String name = (String) hs.getAttribute("name");
    
    String selectedBook = request.getParameter("booknames");
    String quantityStr = request.getParameter("qntity");
    int quantity = 0;
    try {
        quantity = Integer.parseInt(quantityStr);
    } catch (NumberFormatException e) {
        quantity = 0;  
    }

    if (selectedBook != null && quantity > 0) {
        Configuration cfg = new Configuration();
        cfg.configure("hibernate.cfg.xml");
        cfg.addAnnotatedClass(B_Bean.class);

        SessionFactory sf = cfg.buildSessionFactory();
        Session s = sf.openSession();
        Transaction tr = s.beginTransaction();

        Criteria criteria = s.createCriteria(B_Bean.class);
        criteria.add(Restrictions.eq("bookname", selectedBook));

        List<B_Bean> books = criteria.list();

        B_Bean book = books.isEmpty() ? null : books.get(0);

        if (book != null) {
            String priceStr = book.getPrice();
            double price = 0.0;
            try {
                price = Double.parseDouble(priceStr);
            } catch (NumberFormatException e) {
                price = 0.0;  
            }

%>

<div class="container">
    <div class="book-details">
        <h3>Book: <%= book.getBookname() %></h3>
        <h4>Quantity: <%= quantity %></h4>
        <h4>Price per book: $<%= price %></h4>
        <h4>Total price: $<%= price * quantity %></h4>
        <h4>Thank you for purchasing!</h4>
    </div>
    <!-- Button container with flexbox -->
    <div class="button-container">
        <!-- Button to go to Homepage -->
        <a href="First_WelcomePage.jsp" class="button">Go to Homepage</a>
        <!-- New Button to go to Book List -->
        <a href="BookList.jsp" class="button">Go to Book List</a>
    </div>
</div>

<%
            tr.commit();
        } else {
%>
            <div class="container">
                <h4>Sorry, the book is not available!</h4>
                <a href="BookList.jsp" class="button">Go to BookList</a>
            </div>
<%
        }

        s.close();
    } else {
%>
        <div class="container">
            <h4>Please select a book and enter a valid quantity.</h4>
            <a href="BookList.jsp" class="button">Go to BookList</a>
        </div>
<%
    }
%>

<!-- Logout Button -->
<a href="logoutbnd.jsp" class="logout">Logout</a>

</body>
</html>
