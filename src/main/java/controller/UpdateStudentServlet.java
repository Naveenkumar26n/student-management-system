package controller;

import dao.StudentDAO;
import model.Student;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet("/update")
public class UpdateStudentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        Student s = new Student();
        s.setId(Integer.parseInt(request.getParameter("id")));
        s.setName(request.getParameter("name"));
        s.setEmail(request.getParameter("email"));
        s.setCourse(request.getParameter("course"));

        StudentDAO dao = new StudentDAO();
        dao.updateStudent(s);

        response.sendRedirect("view");
    }
}
