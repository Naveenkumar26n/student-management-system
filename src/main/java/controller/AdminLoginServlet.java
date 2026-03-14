package controller;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet("/adminLogin")
public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if(username.equals("admin") && password.equals("123")) {

            HttpSession session = request.getSession();
            session.setAttribute("role", "admin");

            response.sendRedirect("view");

        } else {
            response.getWriter().println("Invalid Admin Credentials");
        }
    }
}
