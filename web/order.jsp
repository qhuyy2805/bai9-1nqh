<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register</title>
    <link rel="stylesheet" href="styles/main.css">
</head>
<body>
    <h1>Register for Order Confirmation</h1>

    <form action="OrderServlet" method="post">
        <input type="hidden" name="action" value="registerUser">

        <label>First Name:</label>
        <input type="text" name="firstName" required><br>

        <label>Last Name:</label>
        <input type="text" name="lastName" required><br>

        <label>Email:</label>
        <input type="email" name="email" required><br>

        <input type="submit" value="Register">
    </form>

    <form action="index.jsp" method="get">
        <input type="submit" value="Return List Order">
    </form>
</body>
</html>
