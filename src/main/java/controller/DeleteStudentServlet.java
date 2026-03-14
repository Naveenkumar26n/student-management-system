package controller;

import java.io.IOException;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.StudentDAO;

@WebServlet("/delete")
public class DeleteStudentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {

        HttpSession session = request.getSession(false);

    
        if(session != null && "admin".equals(session.getAttribute("role"))) {

            int id = Integer.parseInt(request.getParameter("id"));
            new StudentDAO().deleteStudent(id);
            response.sendRedirect("view");

        } else {
            response.getWriter().println("Access Denied: Only Developer can delete students.");
        }
    }
}
