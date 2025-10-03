package com.selfcare.servlet;

import com.selfcare.dao.UserDAO;
import com.selfcare.model.User;
import com.selfcare.util.HashUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("register".equals(action)) doRegister(req, resp);
        else if ("login".equals(action)) doLogin(req, resp);
    }

    private void doRegister(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (name == null || email == null || password == null) {
            req.setAttribute("error", "Please fill all fields.");
            req.getRequestDispatcher("signup.jsp").forward(req, resp);
            return;
        }

        String hash = HashUtil.sha256(password);
        User u = new User();
        u.setName(name);
        u.setEmail(email);
        u.setPasswordHash(hash);
        boolean ok = UserDAO.register(u);
        if (ok) {
            resp.sendRedirect("login.jsp?msg=registered");
        } else {
            req.setAttribute("error","Registration failed (email may be used).");
            req.getRequestDispatcher("signup.jsp").forward(req, resp);
        }
    }

    private void doLogin(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        User u = UserDAO.findByEmail(email);
        if (u != null && u.getPasswordHash().equals(HashUtil.sha256(password))) {
            HttpSession s = req.getSession();
            s.setAttribute("userId", u.getId());
            s.setAttribute("userName", u.getName());
            resp.sendRedirect("dashboard.jsp");
            return;
        }
        req.setAttribute("error","Invalid credentials.");
        req.getRequestDispatcher("login.jsp").forward(req, resp);
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("logout".equals(action)) {
            req.getSession().invalidate();
            resp.sendRedirect("index.jsp");
        } else {
            resp.sendRedirect("index.jsp");
        }
    }
}
