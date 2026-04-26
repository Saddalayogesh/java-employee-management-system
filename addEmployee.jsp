<!DOCTYPE html>
<html>
<head>
    <title>Add Employee</title>
</head>
<body>
    <h2>Add New Employee</h2>
    <form action="EmployeeServlet" method="post">
        <label>Name:</label><input type="text" name="name" required><br>
        <label>Email:</label><input type="text" name="email" required><br>
        <label>Department:</label><input type="text" name="department" required><br>
        <label>Salary:</label><input type="number" step="0.01" name="salary" required><br>
        <input type="submit" value="Add Employee">
    </form>
</body>
</html>