<%@ page import="java.util.Map" %>
<%@ page import="com.ecommerce.dao.ProductDAO" %>
<%@ page import="com.ecommerce.model.Product" %>
<%
    Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
    double total = 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cart - MyShop</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<header><h2>Your Cart</h2></header>
<main>
<%
    if (cart == null || cart.isEmpty()) {
%>
    <p style="text-align:center;">Cart is empty.</p>
<%
    } else {
%>
    <table class="cart-table">
        <tr><th>Product</th><th>Price</th><th>Qty</th><th>Total</th><th>Action</th></tr>
        <%
            ProductDAO pdao = new ProductDAO();
            for (Integer pid : cart.keySet()) {
                Product p = pdao.findById(pid);
                int q = cart.get(pid);
                double line = p.getPrice() * q;
                total += line;
        %>
            <tr>
                <td><%= p.getName() %></td>
                <td>$<%= p.getPrice() %></td>
                <td>
                    <form action="cart" method="get">
                        <input type="hidden" name="update" value="<%= p.getId() %>" />
                        <input type="number" name="qty" value="<%= q %>" min="1" style="width:60px;" />
                        <button type="submit" class="btn">Update</button>
                    </form>
                </td>
                <td>$<%= line %></td>
                <td><a class="btn" href="cart?remove=<%= p.getId() %>">Remove</a></td>
            </tr>
        <%
            }
        %>
    </table>
    <h3 style="text-align:center;">Grand Total: $<%= total %></h3>
    <a class="btn" href="checkout.jsp" style="display:block; width:200px; margin:10px auto; text-align:center;">Checkout</a>
<%
    }
%>
</main>
</body>
</html>
