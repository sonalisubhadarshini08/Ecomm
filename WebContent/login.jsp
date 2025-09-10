<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - MyShop</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<h2>Login</h2>
<form action="login" method="post">
    <label>Email: <input type="email" name="email" required></label><br><br>
    <label>Password: <input type="password" name="password" required></label><br><br>
    <button type="submit" class="btn">Login</button>
</form>
<p>Don't have account? <a href="register.jsp">Register</a></p>
<%
    if (request.getAttribute("error") != null) {
%>
    <p style="color:red;"><%= request.getAttribute("error") %></p>
<%
    }
%>
</body>
</html>
