<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %> 
<%
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/employee_management", "root", "Yogesh@123");
        
        pstmt = conn.prepareStatement("SELECT * FROM employees");
        rs = pstmt.executeQuery();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Management System</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <div class="background">
        <div class="overlay">
            <div class="content">
                <h1>Welcome to ThinkHMP</h1>
                <p>At ThinkHMP, we strive to create a collaborative work environment that fosters growth and innovation. Our team is dedicated to delivering excellence in every project, ensuring client satisfaction and long-term success.</p>
                <h2>Employee List</h2>
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Department</th>
                        <th>Salary</th>
                        <th>Actions</th>
                    </tr>
                    <% while(rs.next()) { %>
                    <tr>
                        <td><%= rs.getInt("id") %></td>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("email") %></td>
                        <td><%= rs.getString("department") %></td>
                        <td><%= rs.getDouble("salary") %></td>
                        <td>
                            <a class="edit" href="EmployeeServlet?action=edit&id=<%= rs.getInt("id") %>">Edit</a> |
                            <a class="delete" href="EmployeeServlet?action=delete&id=<%= rs.getInt("id") %>">Delete</a>
                        </td>
                    </tr>
                    <% } %>
                </table>
                <br>
                <a class="add-employee" href="addEmployee.jsp">Add New Employee</a>
            </div>
        </div>
    </div>
</body>
</html>
<%
    } catch (Exception e) {
        out.println("<h3>Error: Unable to connect to the database.</h3>");
        StringWriter sw = new StringWriter();
        PrintWriter pw = new PrintWriter(sw);
        e.printStackTrace(pw);
        out.println("<pre>" + sw.toString() + "</pre>");
    } finally {
        try {
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>