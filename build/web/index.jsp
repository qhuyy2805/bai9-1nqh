<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Order List</title>
    <link rel="stylesheet" href="styles/index.css" type="text/css"/>
</head>
<body>
    <h1>Order Your Food</h1>

    <form action="OrderServlet" method="post">
        
        <input type="hidden" name="action" value="selectDishes">

        <label><input type="checkbox" name="food" value="Pizza"> Pizza</label><br>
        <label><input type="checkbox" name="food" value="Burger"> Burger</label><br>
        <label><input type="checkbox" name="food" value="Salad"> Salad</label><br>
        <label><input type="checkbox" name="food" value="Pasta"> Pasta</label><br>
        <label><input type="checkbox" name="food" value="Sushi"> Sushi</label><br>

        <br>
        <input type="submit" value="Register for Confirm">
    </form>
</body>
</html>
