<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Index Page</title>
</head>
<body>
    <h2>Welcome! Please Enter Your Name:</h2>
    <form action="welcome" method="post">
        <label for="userName">Name:</label>
        <input type="text" id="userName" name="userName" required>
        <input type="submit" value="Submit">
    </form>
</body>
</html>