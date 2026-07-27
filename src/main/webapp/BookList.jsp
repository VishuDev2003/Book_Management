<%@ page import="Book.B_Bean"%>
<%@ page import="org.hibernate.Session"%>
<%@ page import="org.hibernate.SessionFactory"%>
<%@ page import="org.hibernate.Transaction"%>
<%@ page import="org.hibernate.cfg.Configuration"%>
<%@ page import="java.util.List"%>
<%@page import="org.hibernate.Criteria"%>


<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Book List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f9f9f9;
            text-align: center;
            padding: 20px;
        }
        h2 {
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
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        table, th, td {
            border: 1px solid #ddd;
        }
        th, td {
            padding: 12px;
            text-align: center;
        }
        th {
            background-color: #3498db;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f2f2f2;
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
        header {
            margin-bottom: 20px;
        }
        hr {
            border: 0;
            height: 1px;
            background-color: #ddd;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h2><b>Book List</b></h2>
            <hr>
            <b>Welcome, Book List Here</b>
        </header>

        <% 
            Configuration cfg = new Configuration();
            cfg.configure("hibernate.cfg.xml");
            cfg.addAnnotatedClass(B_Bean.class);
            
            SessionFactory sf = cfg.buildSessionFactory();
            Session s = sf.openSession();
            Transaction tr = s.beginTransaction();

            Criteria criteria = s.createCriteria(B_Bean.class);
            List<B_Bean> bookList = criteria.list();
        %>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>NAME</th>
                    <th>AUTHOR</th>
                    <th>PRICE</th>
                    <th>BUY NOW</th>
                </tr>
            </thead>
            <tbody>
                <% 
                    for (B_Bean book : bookList) {
                %>
                    <tr>
                        <td><%= book.getId() %></td>
                        <td><%= book.getBookname() %></td>
                        <td><%= book.getAuthor() %></td>
                        <td><%= book.getPrice() %></td>
                        <td><a href="confirmbook.jsp?bookId=<%= book.getId() %>"><button><b>BUY NOW</b></button></a></td>
                    </tr>
                <% 
                    }
                %>
            </tbody>
        </table>

        <% 
            tr.commit();
            s.close();
            sf.close(); 
        %>
    </div>
</body>
</html>
