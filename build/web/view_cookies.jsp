<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Cookies</title>
    <link rel="stylesheet" href="styles/main.css">
</head>
<body>
    <h1>Cookies Stored</h1>

    <table border="1" cellpadding="8" style="margin:auto; border-collapse: collapse;">
        <tr>
            <th>Cookie Name</th>
            <th>Value</th>
        </tr>
        <c:forEach var="c" items="${cookie}">
            <tr>
                <td><c:out value="${c.key}" /></td>
                <td><c:out value="${c.value.value}" /></td>
            </tr>
        </c:forEach>
    </table>
    <h2 style="text-align: center; margin-top: 20px;">Selected Dishes</h2>

<div style="text-align: center; margin-top: 10px;">
    <c:forEach var="dish" items="${sessionScope.selectedDishes}">
        <div>${dish}</div>
    </c:forEach>
</div>

    <p><a href="index.jsp">Return to Order</a></p>
    <p><a href="order.jsp">Return to Register</a></p>
</body>
</html>
