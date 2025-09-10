<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - MyShop</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<h2>Register</h2>
<form action="register" method="post">
    <label>Name: <input type="text" name="name" required></label><br><br>
    <label>Email: <input type="email" name="email" required></label><br><br>
    <label>Password: <input type="password" name="password" required></label><br><br>
    <button type="submit" class="btn">Register</button>
</form>
<%
    if (request.getAttribute("error") != null) {
%>
    <p style="color:red;"><%= request.getAttribute("error") %></p>
<%
    }
%>
</body>
</html>
