package com.traceyourplace.controller;

import com.traceyourplace.dao.AdminDAO;
import com.traceyourplace.model.Admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/AdminRegistrationServlet")
public class AdminRegistrationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private AdminDAO adminDAO;

    @Override
    public void init() throws ServletException {
        adminDAO = new AdminDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("admin-registration.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String phone = request.getParameter("phone");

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

        if (errorMessage.length() > 0) {
            request.setAttribute("errorMessage", errorMessage.toString());
            request.getRequestDispatcher("admin-registration.jsp").forward(request, response);
            return;
        }

        try {
            if (adminDAO.emailExists(email)) {
                request.setAttribute("errorMessage", "Email already exists. Please use a different email.");
                request.getRequestDispatcher("admin-registration.jsp").forward(request, response);
                return;
            }

            Admin admin = new Admin(fullName, email, password, phone);

            if (adminDAO.registerAdmin(admin)) {
                request.setAttribute("successMessage", "Registration successful! Please login to continue.");
                request.getRequestDispatcher("admin-login.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "Registration failed. Please try again.");
                request.getRequestDispatcher("admin-registration.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred during registration. Please try again.");
            request.getRequestDispatcher("admin-registration.jsp").forward(request, response);
        }
    }

    private boolean isValidEmail(String email) {
        return email.matches("^[A-Za-z0-9+_.-]+@(.+)$");
    }

    private boolean isValidPhone(String phone) {
        return phone.matches("^[0-9]{10}$");
    }
}
