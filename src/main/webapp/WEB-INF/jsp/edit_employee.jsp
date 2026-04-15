<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Employee</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f6f8;
            margin: 0;
            padding: 20px;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        .form-container {
            max-width: 500px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #555;
        }

        input[type="text"],
        input[type="email"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }

        input[type="submit"] {
            background-color: #2196F3;
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            width: 100%;
            font-size: 16px;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #0b7dda;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            text-decoration: none;
            color: #4CAF50;
            font-weight: bold;
        }

        .back-link:hover {
            color: #388e3c;
        }
    </style>
</head>
<body>
<h2>Edit Employee</h2>
<div class="form-container">
    <form action="/update" method="post">
        <input type="hidden" name="id" value="${employee.id}" />

        <label for="name">Name</label>
        <input type="text" name="name" id="name" value="${employee.name}" required />

        <label for="email">Email</label>
        <input type="email" name="email" id="email" value="${employee.email}" required />

        <label for="department">Department</label>
        <input type="text" name="department" id="department" value="${employee.department}" required />

        <label for="salary">Salary</label>
        <input type="number" name="salary" id="salary" value="${employee.salary}" required />

        <input type="submit" value="Update Employee" />
    </form>
    <a class="back-link" href="/">← Back to List</a>
</div>
</body>
</html>
