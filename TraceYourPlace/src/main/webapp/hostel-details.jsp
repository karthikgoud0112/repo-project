<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.traceyourplace.model.Student" %>
<%@ page import="com.traceyourplace.model.Hostel" %>
<%@ page import="com.traceyourplace.dao.HostelDAO" %>
<%
    Student student = (Student) session.getAttribute("student");

    String hostelIdParam = request.getParameter("id");
    Hostel hostel = null;

    if (hostelIdParam != null) {
        try {
            int hostelId = Integer.parseInt(hostelIdParam);
            HostelDAO hostelDAO = new HostelDAO();
            hostel = hostelDAO.getHostelById(hostelId);
        } catch (NumberFormatException e) {
            // Invalid ID
        }
    }

    if (hostel == null) {
        response.sendRedirect("SearchHostelServlet");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= hostel.getHostelName() %> - Trace Your Place</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
    <style>
        .hostel-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 3rem 0;
        }
        .hostel-image {
            height: 400px;
            object-fit: cover;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }
        .placeholder-image {
            height: 400px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 4rem;
        }
        .info-card {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
            border: none;
        }
        .price-highlight {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            color: white;
            border-radius: 15px;
            padding: 1.5rem;
            text-align: center;
        }
        .facility-tag {
            background: #e9ecef;
            color: #6c757d;
            padding: 8px 12px;
            border-radius: 20px;
            font-size: 0.9rem;
            margin: 4px;
            display: inline-block;
        }
        .contact-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px;
            padding: 2rem;
        }
        .btn-callback {
            background: #28a745;
            border: none;
            border-radius: 25px;
            padding: 12px 30px;
            font-weight: 600;
        }
        .btn-callback:hover {
            background: #20c997;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand fw-bold" href="#">🏠 Trace Your Place</a>
            <div class="navbar-nav ms-auto">
                <a href="SearchHostelServlet" class="nav-link text-white me-3">
                    <i class="fas fa-arrow-left me-2"></i>Back to Search
                </a>
                <% if (student != null) { %>
                    <div class="dropdown">
                        <a class="nav-link dropdown-toggle text-white" href="#" role="button" data-bs-toggle="dropdown">
                            <i class="fas fa-user me-2"></i><%= student.getFullName() %>
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="student-dashboard.jsp">Dashboard</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="LogoutServlet">Logout</a></li>
                        </ul>
                    </div>
                <% } else { %>
                    <a href="student-login.jsp" class="nav-link text-white">Login</a>
                <% } %>
            </div>
        </div>
    </nav>

    <!-- Hostel Header -->
    <section class="hostel-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1 class="display-4 fw-bold"><%= hostel.getHostelName() %></h1>
                    <p class="lead mb-0">
                        <i class="fas fa-map-marker-alt me-2"></i>
                        <%= hostel.getAddress() %>, <%= hostel.getCity() %>, <%= hostel.getState() %>
                    </p>
                </div>
                <div class="col-md-4 text-end">
                    <div class="price-highlight">
                        <div class="h2 mb-1">₹<%= hostel.getRentPerMonth() %></div>
                        <div>per month</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Messages -->
    <div class="container mt-4">
        <% if (request.getAttribute("successMessage") != null) { %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <%= request.getAttribute("successMessage") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <%= request.getAttribute("errorMessage") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>
    </div>

    <!-- Hostel Details -->
    <div class="container my-5">
        <div class="row">
            <!-- Main Content -->
            <div class="col-lg-8">
                <!-- Image Section -->
                <div class="info-card">
                    <% if (hostel.getImageUrl() != null && !hostel.getImageUrl().isEmpty()) { %>
                        <img src="<%= hostel.getImageUrl() %>" alt="<%= hostel.getHostelName() %>" class="img-fluid hostel-image w-100">
                    <% } else { %>
                        <div class="placeholder-image w-100">
                            <i class="fas fa-building"></i>
                        </div>
                    <% } %>
                </div>

                <!-- Description -->
                <div class="info-card">
                    <h3 class="mb-4">About This Hostel</h3>
                    <p class="lead"><%= hostel.getDescription() %></p>
                </div>

                <!-- Room Information -->
                <div class="info-card">
                    <h3 class="mb-4">Room Information</h3>
                    <div class="row text-center">
                        <div class="col-md-3">
                            <div class="h4 text-primary"><%= hostel.getRoomType() %></div>
                            <div class="text-muted">Room Type</div>
                        </div>
                        <div class="col-md-3">
                            <div class="h4 text-info"><%= hostel.getTotalRooms() %></div>
                            <div class="text-muted">Total Rooms</div>
                        </div>
                        <div class="col-md-3">
                            <div class="h4 text-success"><%= hostel.getAvailableRooms() %></div>
                            <div class="text-muted">Available</div>
                        </div>
                        <div class="col-md-3">
                            <div class="h4 text-warning"><%= hostel.getTotalRooms() - hostel.getAvailableRooms() %></div>
                            <div class="text-muted">Occupied</div>
                        </div>
                    </div>
                </div>

                <!-- Facilities -->
                <div class="info-card">
                    <h3 class="mb-4">Facilities & Amenities</h3>
                    <div class="mb-3">
                        <% 
                            String[] facilities = hostel.getFacilities().split(",");
                            for (String facility : facilities) { 
                        %>
                            <span class="facility-tag">
                                <i class="fas fa-check-circle text-success me-2"></i><%= facility.trim() %>
                            </span>
                        <% } %>
                    </div>
                </div>

                <!-- Nearby Colleges -->
                <div class="info-card">
                    <h3 class="mb-4">Nearby Educational Institutions</h3>
                    <p><%= hostel.getNearColleges() %></p>
                </div>

                <!-- Location -->
                <div class="info-card">
                    <h3 class="mb-4">Location Details</h3>
                    <div class="row">
                        <div class="col-md-6">
                            <p><strong>Complete Address:</strong><br>
                            <%= hostel.getAddress() %></p>
                        </div>
                        <div class="col-md-6">
                            <p><strong>City:</strong> <%= hostel.getCity() %><br>
                            <strong>State:</strong> <%= hostel.getState() %><br>
                            <strong>Pincode:</strong> <%= hostel.getPincode() %></p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Sidebar -->
            <div class="col-lg-4">
                <!-- Contact Card -->
                <div class="contact-card">
                    <h4 class="mb-4 text-center">Interested in this hostel?</h4>

                    <% if (hostel.getAvailableRooms() > 0) { %>
                        <div class="alert alert-light mb-4">
                            <i class="fas fa-check-circle text-success me-2"></i>
                            <strong><%= hostel.getAvailableRooms() %> rooms available</strong>
                        </div>
                    <% } else { %>
                        <div class="alert alert-warning mb-4">
                            <i class="fas fa-exclamation-triangle me-2"></i>
                            <strong>Currently full - Join waiting list</strong>
                        </div>
                    <% } %>

                    <% if (student != null) { %>
                        <button type="button" class="btn btn-callback btn-success w-100 mb-3" 
                                onclick="requestCallback(<%= hostel.getHostelId() %>, '<%= hostel.getHostelName() %>')">
                            <i class="fas fa-phone me-2"></i>Request Callback
                        </button>
                        <p class="text-center mb-0">
                            <small>The hostel owner will contact you on<br>
                            <strong><%= student.getPhone() %></strong></small>
                        </p>
                    <% } else { %>
                        <a href="student-login.jsp" class="btn btn-light w-100 mb-3">
                            <i class="fas fa-sign-in-alt me-2"></i>Login to Contact
                        </a>
                        <p class="text-center mb-0">
                            <small>Please login to request callback from the hostel owner</small>
                        </p>
                    <% } %>
                </div>

                <!-- Quick Info -->
                <div class="info-card mt-4">
                    <h5 class="mb-3">Quick Information</h5>
                    <ul class="list-unstyled">
                        <li class="mb-2">
                            <i class="fas fa-rupee-sign text-success me-2"></i>
                            <strong>₹<%= hostel.getRentPerMonth() %></strong> per month
                        </li>
                        <li class="mb-2">
                            <i class="fas fa-bed text-primary me-2"></i>
                            <strong><%= hostel.getRoomType() %></strong> occupancy
                        </li>
                        <li class="mb-2">
                            <i class="fas fa-map-marker-alt text-danger me-2"></i>
                            <strong><%= hostel.getCity() %>, <%= hostel.getState() %></strong>
                        </li>
                        <li class="mb-2">
                            <i class="fas fa-door-open text-info me-2"></i>
                            <strong><%= hostel.getAvailableRooms() %></strong> rooms available
                        </li>
                    </ul>
                </div>

                <!-- Share -->
                <div class="info-card">
                    <h5 class="mb-3">Share this hostel</h5>
                    <div class="d-flex justify-content-around">
                        <button class="btn btn-outline-primary btn-sm" onclick="shareHostel('whatsapp')">
                            <i class="fab fa-whatsapp"></i> WhatsApp
                        </button>
                        <button class="btn btn-outline-info btn-sm" onclick="shareHostel('telegram')">
                            <i class="fab fa-telegram"></i> Telegram
                        </button>
                        <button class="btn btn-outline-secondary btn-sm" onclick="shareHostel('copy')">
                            <i class="fas fa-copy"></i> Copy Link
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Callback Modal -->
    <div class="modal fade" id="callbackModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Request Callback</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form action="CallbackServlet" method="post">
                    <div class="modal-body">
                        <input type="hidden" id="callbackHostelId" name="hostelId" value="<%= hostel.getHostelId() %>">
                        <p>Request a callback from <strong><%= hostel.getHostelName() %></strong>.</p>
                        <p>The hostel owner will contact you on: <strong><%= student != null ? student.getPhone() : "" %></strong></p>

                        <div class="mb-3">
                            <label for="callbackMessage" class="form-label">Additional Message (Optional)</label>
                            <textarea class="form-control" id="callbackMessage" name="message" rows="3" 
                                      placeholder="Any specific requirements or questions about the hostel?"></textarea>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-success">Send Callback Request</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="bg-dark text-white py-4 mt-5">
        <div class="container">
            <div class="row">
                <div class="col-lg-6">
                    <h5>Trace Your Place</h5>
                    <p class="mb-0">Connecting students with perfect hostel accommodations.</p>
                </div>
                <div class="col-lg-6 text-lg-end">
                    <p class="mb-0">&copy; 2025 Trace Your Place. All rights reserved.</p>
                </div>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/js/all.min.js"></script>

    <script>
        function requestCallback(hostelId, hostelName) {
            new bootstrap.Modal(document.getElementById('callbackModal')).show();
        }

        function shareHostel(platform) {
            const url = window.location.href;
            const text = 'Check out <%= hostel.getHostelName() %> on Trace Your Place';

            switch(platform) {
                case 'whatsapp':
                    window.open(`https://wa.me/?text=${encodeURIComponent(text + ' ' + url)}`);
                    break;
                case 'telegram':
                    window.open(`https://t.me/share/url?url=${encodeURIComponent(url)}&text=${encodeURIComponent(text)}`);
                    break;
                case 'copy':
                    navigator.clipboard.writeText(url).then(() => {
                        alert('Link copied to clipboard!');
                    });
                    break;
            }
        }
    </script>
</body>
</html>
