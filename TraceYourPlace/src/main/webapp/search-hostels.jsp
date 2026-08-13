<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.traceyourplace.model.Student" %>
<%@ page import="com.traceyourplace.model.Hostel" %>
<%@ page import="java.util.List" %>
<%
    Student student = (Student) session.getAttribute("student");
    List<Hostel> hostels = (List<Hostel>) request.getAttribute("hostels");
    String searchType = (String) request.getAttribute("searchType");
    String searchValue = (String) request.getAttribute("searchValue");

    if (hostels == null) {
        hostels = new java.util.ArrayList<>();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Hostels - Trace Your Place</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
    <style>
        .search-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem 0;
        }
        .hostel-card {
            transition: all 0.3s ease;
            border: none;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            position: relative;
        }
        .hostel-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.15);
        }
        .price-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background: #28a745;
            color: white;
            padding: 8px 15px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.9rem;
            z-index: 2;
        }
        .hostel-image {
            height: 200px;
            object-fit: cover;
            width: 100%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 3rem;
        }
        .facility-tag {
            background: #e9ecef;
            color: #6c757d;
            padding: 4px 8px;
            border-radius: 15px;
            font-size: 0.75rem;
            margin: 2px;
            display: inline-block;
        }
        .search-form {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .availability-badge {
            position: absolute;
            top: 15px;
            left: 15px;
            padding: 8px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }
        .available { background: #28a745; color: white; }
        .limited { background: #ffc107; color: #000; }
        .full { background: #dc3545; color: white; }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand fw-bold" href="#">🏠 Trace Your Place</a>
            <div class="navbar-nav ms-auto">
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

    <!-- Search Header -->
    <section class="search-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1 class="display-5 fw-bold">Find Your Perfect Hostel</h1>
                    <p class="lead mb-0">
                        <% if (searchValue != null && !searchValue.isEmpty()) { %>
                            Showing results for <%= searchType != null ? searchType : "search" %>: "<%= searchValue %>"
                        <% } else { %>
                            Browse all available hostels
                        <% } %>
                    </p>
                </div>
                <div class="col-md-4 text-end">
                    <i class="fas fa-search" style="font-size: 4rem; opacity: 0.3;"></i>
                </div>
            </div>
        </div>
    </section>

    <!-- Search Form -->
    <div class="container mt-4">
        <div class="search-form">
            <h4 class="mb-4">Refine Your Search</h4>
            <form action="SearchHostelServlet" method="post">
                <div class="row">
                    <div class="col-md-4">
                        <label for="searchType" class="form-label">Search By</label>
                        <select class="form-select" id="searchType" name="searchType">
                            <option value="city" <%= "city".equals(searchType) ? "selected" : "" %>>City</option>
                            <option value="college" <%= "college".equals(searchType) ? "selected" : "" %>>College</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label for="searchValue" class="form-label">Search Term</label>
                        <input type="text" class="form-control" id="searchValue" name="searchValue" 
                               value="<%= searchValue != null ? searchValue : "" %>" 
                               placeholder="Enter city or college name">
                    </div>
                    <div class="col-md-2 d-flex align-items-end">
                        <button type="submit" class="btn btn-primary w-100">
                            <i class="fas fa-search me-2"></i>Search
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>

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

        <% if (request.getAttribute("message") != null) { %>
            <div class="alert alert-info alert-dismissible fade show" role="alert">
                <%= request.getAttribute("message") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>
    </div>

    <!-- Search Results -->
    <div class="container my-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3>Search Results (<%= hostels.size() %> found)</h3>
            <div class="dropdown">
                <button class="btn btn-outline-secondary dropdown-toggle" type="button" data-bs-toggle="dropdown">
                    Sort By
                </button>
                <ul class="dropdown-menu">
                    <li><a class="dropdown-item" href="#" onclick="sortHostels('price-low')">Price: Low to High</a></li>
                    <li><a class="dropdown-item" href="#" onclick="sortHostels('price-high')">Price: High to Low</a></li>
                    <li><a class="dropdown-item" href="#" onclick="sortHostels('availability')">Availability</a></li>
                </ul>
            </div>
        </div>

        <% if (hostels.isEmpty()) { %>
            <div class="text-center py-5">
                <i class="fas fa-search" style="font-size: 4rem; color: #ccc;"></i>
                <h4 class="mt-3 text-muted">No hostels found</h4>
                <p class="text-muted">Try searching with different criteria or browse all available hostels.</p>
                <a href="SearchHostelServlet" class="btn btn-primary">View All Hostels</a>
            </div>
        <% } else { %>
            <div class="row g-4" id="hostel-results">
                <% for (Hostel hostel : hostels) { 
                    String availabilityClass = "";
                    String availabilityText = "";

                    if (hostel.getAvailableRooms() > 10) {
                        availabilityClass = "available";
                        availabilityText = "Available";
                    } else if (hostel.getAvailableRooms() > 0) {
                        availabilityClass = "limited";
                        availabilityText = "Limited";
                    } else {
                        availabilityClass = "full";
                        availabilityText = "Full";
                    }
                %>
                    <div class="col-lg-6 col-md-12">
                        <div class="card hostel-card">
                            <div class="availability-badge <%= availabilityClass %>">
                                <%= availabilityText %>
                            </div>
                            <div class="price-badge">
                                ₹<%= hostel.getRentPerMonth() %>/month
                            </div>

                            <div class="hostel-image">
                                <% if (hostel.getImageUrl() != null && !hostel.getImageUrl().isEmpty()) { %>
                                    <img src="<%= hostel.getImageUrl() %>" class="hostel-image" alt="<%= hostel.getHostelName() %>">
                                <% } else { %>
                                    <i class="fas fa-building"></i>
                                <% } %>
                            </div>

                            <div class="card-body">
                                <h5 class="card-title mb-3"><%= hostel.getHostelName() %></h5>
                                <p class="card-text text-muted"><%= hostel.getDescription() %></p>

                                <div class="mb-3">
                                    <small class="text-muted">
                                        <i class="fas fa-map-marker-alt me-1"></i>
                                        <%= hostel.getAddress() %>, <%= hostel.getCity() %>, <%= hostel.getState() %>
                                    </small>
                                </div>

                                <div class="row text-center mb-3">
                                    <div class="col-4">
                                        <div class="fw-bold text-primary"><%= hostel.getRoomType() %></div>
                                        <small class="text-muted">Room Type</small>
                                    </div>
                                    <div class="col-4">
                                        <div class="fw-bold text-success"><%= hostel.getAvailableRooms() %></div>
                                        <small class="text-muted">Available</small>
                                    </div>
                                    <div class="col-4">
                                        <div class="fw-bold text-info"><%= hostel.getTotalRooms() %></div>
                                        <small class="text-muted">Total Rooms</small>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <strong>Facilities:</strong><br>
                                    <% 
                                        String[] facilities = hostel.getFacilities().split(",");
                                        for (String facility : facilities) { 
                                    %>
                                        <span class="facility-tag"><%= facility.trim() %></span>
                                    <% } %>
                                </div>

                                <div class="mb-3">
                                    <small class="text-muted">
                                        <strong>Near Colleges:</strong> <%= hostel.getNearColleges() %>
                                    </small>
                                </div>

                                <div class="d-flex gap-2">
                                    <a href="hostel-details.jsp?id=<%= hostel.getHostelId() %>" 
                                       class="btn btn-outline-primary">
                                        <i class="fas fa-eye me-1"></i>View Details
                                    </a>

                                    <% if (student != null && hostel.getAvailableRooms() > 0) { %>
                                        <button type="button" class="btn btn-success" 
                                                onclick="requestCallback(<%= hostel.getHostelId() %>, '<%= hostel.getHostelName() %>')">
                                            <i class="fas fa-phone me-1"></i>Request Callback
                                        </button>
                                    <% } else if (student == null) { %>
                                        <a href="student-login.jsp" class="btn btn-success">
                                            <i class="fas fa-sign-in-alt me-1"></i>Login to Contact
                                        </a>
                                    <% } else { %>
                                        <button type="button" class="btn btn-secondary" disabled>
                                            <i class="fas fa-times me-1"></i>Not Available
                                        </button>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>
        <% } %>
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
                        <input type="hidden" id="callbackHostelId" name="hostelId">
                        <p>Request a callback from <strong id="callbackHostelName"></strong>.</p>
                        <p>The hostel owner will contact you on: <strong><%= student != null ? student.getPhone() : "" %></strong></p>

                        <div class="mb-3">
                            <label for="callbackMessage" class="form-label">Additional Message (Optional)</label>
                            <textarea class="form-control" id="callbackMessage" name="message" rows="3" 
                                      placeholder="Any specific requirements or questions?"></textarea>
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
            document.getElementById('callbackHostelId').value = hostelId;
            document.getElementById('callbackHostelName').textContent = hostelName;
            new bootstrap.Modal(document.getElementById('callbackModal')).show();
        }

        function sortHostels(sortType) {
            // This would be implemented to sort hostels client-side or make AJAX request
            console.log('Sorting by:', sortType);
            alert('Sorting functionality will be implemented in the next version.');
        }
    </script>
</body>
</html>
