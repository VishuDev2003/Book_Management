<%@page import="java.util.List"%>
<%@ page import="Book.B_Bean"%>
<%@page import="org.hibernate.cfg.Configuration"%>
<%@page import="org.hibernate.Criteria"%>
<%@page import="org.hibernate.SessionFactory"%>
<%@page import="org.hibernate.Session"%>
<%@page import="org.hibernate.Transaction"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Confirm Book</title>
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
            max-width: 600px;
            margin: 0 auto;
        }
        .logout-button {
            position: absolute;
            right: 20px;
            top: 20px;
        }
        button, select, input[type="text"] {
            padding: 10px;
            margin: 10px 0;
            width: 100%;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        button {
            background-color: #3498db;
            color: white;
            border: none;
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
    <div class="logout-button">
        <a href="logoutbnd.jsp"><button><b>Logout</b></button></a>
    </div>
    <div class="container">
        <h2><b>Confirm Book</b></h2>
        <hr>
        <header>
            <b>Welcome, choose your book below</b>
        </header>
        <form action="buybookbnd.jsp">
            <label for="book"><b>Choose books:</b></label>
            <select id="book" name="booknames">
                <% 
                Configuration cfg = new Configuration();
                cfg.configure("hibernate.cfg.xml");
                cfg.addAnnotatedClass(B_Bean.class);

                SessionFactory sf = cfg.buildSessionFactory();
                Session s = sf.openSession();
                Transaction tr = s.beginTransaction();

                Criteria criteria = s.createCriteria(B_Bean.class);
                List<B_Bean> o = criteria.list();

                for (B_Bean obj : o) {
                %>
                    <option value="<%= obj.getBookname() %>"><%= obj.getBookname() %></option>
                <% 
                }
                %>
            </select>
            <br><br>
            <b>Quantity:</b><input type="text" name="qntity">
            <br><br>
            <button type="submit"><b>Confirm</b></button>
        </form>

        <% 
        tr.commit();
        s.close();
        sf.close(); 
        %>
    </div>
</body>
</html>
