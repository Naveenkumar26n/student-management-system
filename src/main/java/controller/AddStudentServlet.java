package controller;

import java.io.IOException;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.StudentDAO;
import model.Student;

@WebServlet("/add")
public class AddStudentServlet extends HttpServlet {
 protected void doPost(HttpServletRequest req, HttpServletResponse res)
 throws IOException {

    Student s = new Student();
    s.setName(req.getParameter("name"));
    s.setEmail(req.getParameter("email"));
    s.setCourse(req.getParameter("course"));

    new StudentDAO().saveStudent(s);
    res.sendRedirect("view");
 }
}
