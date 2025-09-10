package com.ecommerce.controller;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;
import com.ecommerce.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart == null) cart = new HashMap<>();

        String add = req.getParameter("add");
        String remove = req.getParameter("remove");
        String update = req.getParameter("update");
        String qty = req.getParameter("qty");

        ProductDAO pdao = new ProductDAO();

        if (add != null) {
            int id = Integer.parseInt(add);
            cart.put(id, cart.getOrDefault(id, 0) + 1);
        }

        if (remove != null) {
            int id = Integer.parseInt(remove);
            cart.remove(id);
        }

        if (update != null && qty != null) {
            int id = Integer.parseInt(update);
            int q = Integer.parseInt(qty);
            if (q > 0) cart.put(id, q);
        }

        session.setAttribute("cart", cart);
        resp.sendRedirect("cart.jsp");
    }
}
