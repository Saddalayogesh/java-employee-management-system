<%@ page import="java.sql.*" %>
<%
    int id = (int) request.getAttribute("id");
    String name = (String) request.getAttribute("name");
    String email = (String) request.getAttribute("email");
    String department = (String) request.getAttribute("department");
    double salary = (double) request.getAttribute("salary");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Employee</title>
</head>
<body>
    <h2>Edit Employee</h2>
    <form action="EmployeeServlet" method="post">
        <input type="hidden" name="id" value="<%= id %>">
        <label>Name:</label><input type="text" name="name" value="<%= name %>" required><br>
        <label>Email:</label><input type="text" name="email" value="<%= email %>" required><br>
        <label>Department:</label><input type="text" name="department" value="<%= department %>" required><br>
        <label>Salary:</label><input type="number" step="0.01" name="salary" value="<%= salary %>" required><br>
        <input type="submit" value="Update Employee">
    </form>
</body>
</html>