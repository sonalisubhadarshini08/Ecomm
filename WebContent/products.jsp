<%@ page import="java.util.List" %>
<%@ page import="com.ecommerce.model.Product" %>
<%
    List<Product> products = (List<Product>) request.getAttribute("products");
    if (products == null) {
        // fallback
        com.ecommerce.dao.ProductDAO dao = new com.ecommerce.dao.ProductDAO();
        products = dao.getAll();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products - MyShop</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<header><h2>Products</h2></header>
<section class="products-grid">
    <%
        for (Product p : products) {
    %>
        <div class="product-card">
            <img src="<%= p.getImageUrl() != null ? p.getImageUrl() : 'images/placeholder.png' %>" alt="<%= p.getName() %>" />
            <h3><%= p.getName() %></h3>
            <p><%= p.getDescription() %></p>
            <p>$<%= p.getPrice() %></p>
            <a class="btn" href="cart?add=<%= p.getId() %>">Add to Cart</a>
        </div>
    <%
        }
    %>
</section>
</body>
</html>
