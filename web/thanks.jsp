<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thank You</title>
    <link rel="stylesheet" href="styles/main.css">
</head>
<body>
    <h1>Thanks for Registering!</h1>

    <p><strong>First Name:</strong> ${user.firstName}</p>
    <p><strong>Last Name:</strong> ${user.lastName}</p>
    <p><strong>Email:</strong> ${user.email}</p>

    <h3 style="text-align: center; margin-top: 20px;">You selected these dishes:</h3>

<div style="text-align: center; margin-top: 10px;">
    <c:forEach var="dish" items="${selectedDishes}">
        <div>${dish}</div>
    </c:forEach>
</div>

    <p><a href="index.jsp">Return to Order</a></p>
    <p><a href="order.jsp">Return to Register</a></p>
    <p><a href="view_cookies.jsp">View cookies</a></p>
</body>
</html>
