<%@ page import="com.ecommerce.dao.ProductDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="com.ecommerce.model.Product" %>
<%
    ProductDAO dao = new ProductDAO();
    List<Product> products = dao.getAll();
    request.setAttribute("products", products);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MyShop - Home</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<header>
    <h1>MyShop</h1>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="products">Products</a>
        <a href="cart.jsp">Cart</a>
        <%
            Object user = session.getAttribute("user");
            if (user == null) {
        %>
            <a href="login.jsp">Login</a>
            <a href="register.jsp">Register</a>
        <%
            } else {
        %>
            <a href="orders.jsp">My Orders</a>
            <a href="logout">Logout</a>
        <%
            }
        %>
    </nav>
</header>

<main>
    <section class="hero">
        <h2>Welcome to MyShop</h2>
        <p>Minimal e-commerce demo built with JSP/Servlet/JDBC</p>
        <a class="btn" href="products">Shop Now</a>
    </section>

    <section class="products-grid">
        <%
            for (Product p : products) {
        %>
            <div class="product-card">
                <img src="<%= p.getImageUrl() != null ? p.getImageUrl() : 'images/placeholder.png' %>" alt="<%= p.getName() %>" />
                <h3><%= p.getName() %></h3>
                <p>$<%= p.getPrice() %></p>
                <a class="btn" href="cart?add=<%= p.getId() %>">Add to Cart</a>
            </div>
        <%
            }
        %>
    </section>
</main>

<footer>&copy; 2025 MyShop</footer>
</body>
</html>
