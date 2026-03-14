package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.StudentDAO;
import model.Student;

@WebServlet("/view")
public class ViewStudentServlet extends HttpServlet {
 protected void doGet(HttpServletRequest req, HttpServletResponse res)
 throws ServletException, IOException {

    List<Student> list = new StudentDAO().getAllStudents();
    req.setAttribute("students", list);
    req.getRequestDispatcher("viewStudents.jsp").forward(req, res);
 }
}
