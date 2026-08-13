package com.traceyourplace.controller;

import com.traceyourplace.dao.StudentDAO;
import com.traceyourplace.model.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/StudentRegistrationServlet")
public class StudentRegistrationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDAO;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Redirect to registration page
        response.sendRedirect("student-registration.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        // Get form parameters
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String phone = request.getParameter("phone");
        String collegeName = request.getParameter("collegeName");

        // Validate input
        StringBuilder errorMessage = new StringBuilder();

        if (fullName == null || fullName.trim().isEmpty()) {
            errorMessage.append("Full name is required. ");
        }

        if (email == null || email.trim().isEmpty()) {
            errorMessage.append("Email is required. ");
        } else if (!isValidEmail(email)) {
            errorMessage.append("Please enter a valid email address. ");
        }

        if (password == null || password.trim().isEmpty()) {
            errorMessage.append("Password is required. ");
        } else if (password.length() < 6) {
            errorMessage.append("Password must be at least 6 characters long. ");
        }

        if (confirmPassword == null || !password.equals(confirmPassword)) {
            errorMessage.append("Passwords do not match. ");
        }

        if (phone == null || phone.trim().isEmpty()) {
            errorMessage.append("Phone number is required. ");
        } else if (!isValidPhone(phone)) {
            errorMessage.append("Please enter a valid 10-digit phone number. ");
        }

        if (collegeName == null || collegeName.trim().isEmpty()) {
            errorMessage.append("College name is required. ");
        }

        if (errorMessage.length() > 0) {
            request.setAttribute("errorMessage", errorMessage.toString());
            request.getRequestDispatcher("student-registration.jsp").forward(request, response);
            return;
        }

        try {
            // Check if email already exists
            if (studentDAO.emailExists(email)) {
                request.setAttribute("errorMessage", "Email already exists. Please use a different email.");
                request.getRequestDispatcher("student-registration.jsp").forward(request, response);
                return;
            }

            // Create new student
            Student student = new Student(fullName, email, password, phone, collegeName);

            // Register student
            if (studentDAO.registerStudent(student)) {
                request.setAttribute("successMessage", "Registration successful! Please login to continue.");
                request.getRequestDispatcher("student-login.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "Registration failed. Please try again.");
                request.getRequestDispatcher("student-registration.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred during registration. Please try again.");
            request.getRequestDispatcher("student-registration.jsp").forward(request, response);
        }
    }

    /**
     * Validate email format
     */
    private boolean isValidEmail(String email) {
        return email.matches("^[A-Za-z0-9+_.-]+@(.+)$");
    }

    /**
     * Validate phone number (10 digits)
     */
    private boolean isValidPhone(String phone) {
        return phone.matches("^[0-9]{10}$");
    }
}
