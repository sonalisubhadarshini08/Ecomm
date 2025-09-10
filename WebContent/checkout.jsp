<%@ page import="java.util.Map" %>
<%
    // Minimal mock checkout - requires user logged in
    Object u = session.getAttribute("user");
    if (u == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Checkout</title><link rel="stylesheet" href="css/style.css"></head>
<body>
<h2>Checkout (Mock)</h2>
<p>This is a mock checkout. In a full project you'd capture address/payment and create order records.</p>
<a href="index.jsp" class="btn">Continue Shopping</a>
</body>
</html>
