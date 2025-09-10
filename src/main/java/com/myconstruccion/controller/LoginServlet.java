package com.myconstruccion.controller;

import com.myconstruccion.dao.UserDAO;
import com.myconstruccion.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class LoginServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        User u = userDAO.validate(email, password);
        if (u != null) {
            HttpSession session = req.getSession(true);
            session.setAttribute("user", u);
            resp.sendRedirect("home.jsp");
        } else {
            resp.sendRedirect("login.jsp?error=Credenciales inválidas");
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.sendRedirect("login.jsp");
    }
}
