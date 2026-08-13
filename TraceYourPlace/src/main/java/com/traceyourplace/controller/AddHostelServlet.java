package com.traceyourplace.controller;

import com.traceyourplace.dao.HostelDAO;
import com.traceyourplace.model.Admin;
import com.traceyourplace.model.Hostel;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/AddHostelServlet")
public class AddHostelServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private HostelDAO hostelDAO;

    @Override
    public void init() throws ServletException {
        hostelDAO = new HostelDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("admin-login.jsp");
            return;
        }

        response.sendRedirect("add-hostel.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("admin-login.jsp");
            return;
        }

        Admin admin = (Admin) session.getAttribute("admin");

        // Get form parameters
        String hostelName = request.getParameter("hostelName");
        String description = request.getParameter("description");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String state = request.getParameter("state");
        String pincode = request.getParameter("pincode");
        String rentPerMonthStr = request.getParameter("rentPerMonth");
        String roomType = request.getParameter("roomType");
        String totalRoomsStr = request.getParameter("totalRooms");
        String availableRoomsStr = request.getParameter("availableRooms");
        String facilities = request.getParameter("facilities");
        String nearColleges = request.getParameter("nearColleges");
        String imageUrl = request.getParameter("imageUrl");

        // Validate input
        StringBuilder errorMessage = new StringBuilder();

        if (hostelName == null || hostelName.trim().isEmpty()) {
            errorMessage.append("Hostel name is required. ");
        }

        if (description == null || description.trim().isEmpty()) {
            errorMessage.append("Description is required. ");
        }

        if (address == null || address.trim().isEmpty()) {
            errorMessage.append("Address is required. ");
        }

        if (city == null || city.trim().isEmpty()) {
            errorMessage.append("City is required. ");
        }

        if (state == null || state.trim().isEmpty()) {
            errorMessage.append("State is required. ");
        }

        if (pincode == null || pincode.trim().isEmpty()) {
            errorMessage.append("Pincode is required. ");
        } else if (!pincode.matches("^[0-9]{6}$")) {
            errorMessage.append("Please enter a valid 6-digit pincode. ");
        }

        BigDecimal rentPerMonth = null;
        if (rentPerMonthStr == null || rentPerMonthStr.trim().isEmpty()) {
            errorMessage.append("Rent per month is required. ");
        } else {
            try {
                rentPerMonth = new BigDecimal(rentPerMonthStr);
                if (rentPerMonth.compareTo(BigDecimal.ZERO) <= 0) {
                    errorMessage.append("Rent must be greater than 0. ");
                }
            } catch (NumberFormatException e) {
                errorMessage.append("Please enter a valid rent amount. ");
            }
        }

        if (roomType == null || roomType.trim().isEmpty()) {
            errorMessage.append("Room type is required. ");
        }

        int totalRooms = 0;
        if (totalRoomsStr == null || totalRoomsStr.trim().isEmpty()) {
            errorMessage.append("Total rooms is required. ");
        } else {
            try {
                totalRooms = Integer.parseInt(totalRoomsStr);
                if (totalRooms <= 0) {
                    errorMessage.append("Total rooms must be greater than 0. ");
                }
            } catch (NumberFormatException e) {
                errorMessage.append("Please enter a valid number for total rooms. ");
            }
        }

        int availableRooms = 0;
        if (availableRoomsStr == null || availableRoomsStr.trim().isEmpty()) {
            errorMessage.append("Available rooms is required. ");
        } else {
            try {
                availableRooms = Integer.parseInt(availableRoomsStr);
                if (availableRooms < 0) {
                    errorMessage.append("Available rooms cannot be negative. ");
                } else if (availableRooms > totalRooms) {
                    errorMessage.append("Available rooms cannot exceed total rooms. ");
                }
            } catch (NumberFormatException e) {
                errorMessage.append("Please enter a valid number for available rooms. ");
            }
        }

        if (facilities == null || facilities.trim().isEmpty()) {
            errorMessage.append("Facilities information is required. ");
        }

        if (nearColleges == null || nearColleges.trim().isEmpty()) {
            errorMessage.append("Near colleges information is required. ");
        }

        if (errorMessage.length() > 0) {
            request.setAttribute("errorMessage", errorMessage.toString());
            request.getRequestDispatcher("add-hostel.jsp").forward(request, response);
            return;
        }

        try {
            // Create hostel object
            Hostel hostel = new Hostel();
            hostel.setAdminId(admin.getAdminId());
            hostel.setHostelName(hostelName);
            hostel.setDescription(description);
            hostel.setAddress(address);
            hostel.setCity(city);
            hostel.setState(state);
            hostel.setPincode(pincode);
            hostel.setRentPerMonth(rentPerMonth);
            hostel.setRoomType(roomType);
            hostel.setTotalRooms(totalRooms);
            hostel.setAvailableRooms(availableRooms);
            hostel.setFacilities(facilities);
            hostel.setNearColleges(nearColleges);
            hostel.setImageUrl(imageUrl);

            // Add hostel
            if (hostelDAO.addHostel(hostel)) {
                request.setAttribute("successMessage", "Hostel added successfully!");
                request.getRequestDispatcher("admin-dashboard.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "Failed to add hostel. Please try again.");
                request.getRequestDispatcher("add-hostel.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while adding hostel. Please try again.");
            request.getRequestDispatcher("add-hostel.jsp").forward(request, response);
        }
    }
}
