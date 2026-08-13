package com.traceyourplace.controller;

import com.traceyourplace.dao.HostelDAO;
import com.traceyourplace.model.Student;
import com.traceyourplace.model.Hostel;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/CallbackServlet")
public class CallbackServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private HostelDAO hostelDAO;

    @Override
    public void init() throws ServletException {
        hostelDAO = new HostelDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        // Redirect to search hostels page
        response.sendRedirect("search-hostels.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("student") == null) {
            response.sendRedirect("student-login.jsp");
            return;
        }

        Student student = (Student) session.getAttribute("student");

        // Get form parameters
        String hostelIdStr = request.getParameter("hostelId");
        String message = request.getParameter("message");

        // Validate input
        if (hostelIdStr == null || hostelIdStr.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Invalid hostel selection.");
            request.getRequestDispatcher("search-hostels.jsp").forward(request, response);
            return;
        }

        int hostelId;
        try {
            hostelId = Integer.parseInt(hostelIdStr);
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid hostel selection.");
            request.getRequestDispatcher("search-hostels.jsp").forward(request, response);
            return;
        }

        try {
            // Get hostel details to find admin ID
            Hostel hostel = hostelDAO.getHostelById(hostelId);

            if (hostel == null) {
                request.setAttribute("errorMessage", "Hostel not found.");
                request.getRequestDispatcher("search-hostels.jsp").forward(request, response);
                return;
            }

            // Create callback request
            boolean success = hostelDAO.createCallbackRequest(
                student.getStudentId(),
                hostelId,
                hostel.getAdminId(),
                student.getPhone(),
                message
            );

            if (success) {
                request.setAttribute("successMessage", 
                    "Callback request sent successfully! The hostel owner will contact you soon on " + student.getPhone());
            } else {
                request.setAttribute("errorMessage", "Failed to send callback request. Please try again.");
            }

            // Forward back to hostel details or search results
            request.getRequestDispatcher("search-hostels.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while sending callback request. Please try again.");
            request.getRequestDispatcher("search-hostels.jsp").forward(request, response);
        }
    }
}
