package com.traceyourplace.controller;

import com.traceyourplace.dao.StudentDAO;
import com.traceyourplace.model.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/StudentLoginServlet")
public class StudentLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDAO;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Redirect to login page
        response.sendRedirect("student-login.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        // Get form parameters
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Validate input
        if (email == null || email.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {

            request.setAttribute("errorMessage", "Please fill in all fields");
            request.getRequestDispatcher("student-login.jsp").forward(request, response);
            return;
        }

        try {
            // Authenticate student
            Student student = studentDAO.authenticateStudent(email, password);

            if (student != null) {
                // Login successful - create session
                HttpSession session = request.getSession();
                session.setAttribute("student", student);
                session.setAttribute("userType", "student");

                // Redirect to student dashboard
                response.sendRedirect("student-dashboard.jsp");

            } else {
                // Login failed
                request.setAttribute("errorMessage", "Invalid email or password");
                request.getRequestDispatcher("student-login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred during login. Please try again.");
            request.getRequestDispatcher("student-login.jsp").forward(request, response);
        }
    }
}
