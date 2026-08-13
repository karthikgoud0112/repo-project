package com.traceyourplace.controller;

import com.traceyourplace.dao.HostelDAO;
import com.traceyourplace.model.Hostel;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/SearchHostelServlet")
public class SearchHostelServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private HostelDAO hostelDAO;

    @Override
    public void init() throws ServletException {
        hostelDAO = new HostelDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String searchType = request.getParameter("searchType");
        String searchValue = request.getParameter("searchValue");

        List<Hostel> hostels = null;

        try {
            if (searchValue == null || searchValue.trim().isEmpty()) {
                // If no search value, get all hostels
                hostels = hostelDAO.getAllHostels();
            } else {
                // Search based on type
                if ("city".equals(searchType)) {
                    hostels = hostelDAO.searchHostelsByCity(searchValue);
                } else if ("college".equals(searchType)) {
                    hostels = hostelDAO.searchHostelsByCollege(searchValue);
                } else {
                    // Default to city search
                    hostels = hostelDAO.searchHostelsByCity(searchValue);
                }
            }

            // Set search results in request
            request.setAttribute("hostels", hostels);
            request.setAttribute("searchType", searchType);
            request.setAttribute("searchValue", searchValue);

            if (hostels.isEmpty()) {
                request.setAttribute("message", "No hostels found matching your search criteria.");
            }

            // Forward to search results page
            request.getRequestDispatcher("search-hostels.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while searching. Please try again.");
            request.getRequestDispatcher("search-hostels.jsp").forward(request, response);
        }
    }
}
