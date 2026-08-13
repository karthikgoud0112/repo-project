<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.traceyourplace.model.Admin" %>
<%@ page import="com.traceyourplace.model.Hostel" %>
<%@ page import="com.traceyourplace.dao.HostelDAO" %>
<%@ page import="java.util.List" %>
<%
    // Check if user is logged in as admin
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null || !"admin".equals(session.getAttribute("userType"))) {
        response.sendRedirect("admin-login.jsp");
        return;
    }

    // Get admin's hostels
    HostelDAO hostelDAO = new HostelDAO();
    List<Hostel> hostels = hostelDAO.getHostelsByAdminId(admin.getAdminId());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Trace Your Place</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
    <style>
        .dashboard-header {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 2rem 0;
        }
        .welcome-card {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            border-radius: 15px;
            padding: 2rem;
        }
        .stats-card {
            background: white;
            border-radius: 15px;
            padding: 1.5rem;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            border-left: 4px solid;
        }
        .stats-card.total { border-left-color: #007bff; }
        .stats-card.available { border-left-color: #28a745; }
        .stats-card.occupied { border-left-color: #ffc107; }
        .hostel-card {
            transition: all 0.3s ease;
            border: none;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .hostel-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.15);
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand fw-bold" href="#">🏠 Trace Your Place - Admin</a>
            <div class="navbar-nav ms-auto">
                <div class="dropdown">
                    <a class="nav-link dropdown-toggle text-white" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="fas fa-user-tie me-2"></i><%= admin.getFullName() %>
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="#" onclick="editProfile()">Edit Profile</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="LogoutServlet">Logout</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </nav>

    <!-- Dashboard Header -->
    <section class="dashboard-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1 class="display-5 fw-bold">Welcome back, <%= admin.getFullName() %>!</h1>
                    <p class="lead mb-0">Manage your hostel listings and connect with students</p>
                </div>
                <div class="col-md-4 text-end">
                    <i class="fas fa-building" style="font-size: 4rem; opacity: 0.3;"></i>
                </div>
            </div>
        </div>
    </section>

    <!-- Success/Error Messages -->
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

    <!-- Dashboard Content -->
    <div class="container my-5">
        <!-- Stats Cards -->
        <div class="row g-4 mb-5">
            <%
                int totalHostels = hostels.size();
                int totalRooms = 0;
                int availableRooms = 0;

                for (Hostel hostel : hostels) {
                    totalRooms += hostel.getTotalRooms();
                    availableRooms += hostel.getAvailableRooms();
                }

                int occupiedRooms = totalRooms - availableRooms;
            %>

            <div class="col-lg-3 col-md-6">
                <div class="stats-card total">
                    <div class="display-4 fw-bold text-primary"><%= totalHostels %></div>
                    <h5>Total Hostels</h5>
                </div>
            </div>

            <div class="col-lg-3 col-md-6">
                <div class="stats-card available">
                    <div class="display-4 fw-bold text-success"><%= availableRooms %></div>
                    <h5>Available Rooms</h5>
                </div>
            </div>

            <div class="col-lg-3 col-md-6">
                <div class="stats-card occupied">
                    <div class="display-4 fw-bold text-warning"><%= occupiedRooms %></div>
                    <h5>Occupied Rooms</h5>
                </div>
            </div>

            <div class="col-lg-3 col-md-6">
                <div class="stats-card total">
                    <div class="display-4 fw-bold text-info"><%= totalRooms %></div>
                    <h5>Total Rooms</h5>
                </div>
            </div>
        </div>

        <!-- Quick Actions -->
        <div class="row mb-5">
            <div class="col-12">
                <div class="welcome-card">
                    <div class="row align-items-center">
                        <div class="col-md-8">
                            <h3 class="mb-3">Ready to expand your business?</h3>
                            <p class="mb-4">Add new hostel listings and reach more students looking for accommodation.</p>
                            <a href="add-hostel.jsp" class="btn btn-light btn-lg me-3">
                                <i class="fas fa-plus me-2"></i>Add New Hostel
                            </a>
                            <a href="#hostels-section" class="btn btn-outline-light btn-lg">
                                <i class="fas fa-list me-2"></i>Manage Hostels
                            </a>
                        </div>
                        <div class="col-md-4 text-center">
                            <i class="fas fa-plus-circle" style="font-size: 6rem; opacity: 0.3;"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Hostels Section -->
        <div id="hostels-section">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="fw-bold">Your Hostels (<%= totalHostels %>)</h2>
                <a href="add-hostel.jsp" class="btn btn-primary">
                    <i class="fas fa-plus me-2"></i>Add New Hostel
                </a>
            </div>

            <% if (hostels.isEmpty()) { %>
                <div class="text-center py-5">
                    <i class="fas fa-building" style="font-size: 4rem; color: #ccc;"></i>
                    <h4 class="mt-3 text-muted">No hostels listed yet</h4>
                    <p class="text-muted">Start by adding your first hostel listing to connect with students.</p>
                    <a href="add-hostel.jsp" class="btn btn-primary btn-lg">
                        <i class="fas fa-plus me-2"></i>Add Your First Hostel
                    </a>
                </div>
            <% } else { %>
                <div class="row g-4">
                    <% for (Hostel hostel : hostels) { %>
                        <div class="col-lg-6 col-md-12">
                            <div class="card hostel-card">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-start mb-3">
                                        <h5 class="card-title mb-0"><%= hostel.getHostelName() %></h5>
                                        <span class="badge bg-success fs-6">₹<%= hostel.getRentPerMonth() %>/month</span>
                                    </div>

                                    <p class="card-text text-muted"><%= hostel.getDescription() %></p>

                                    <div class="mb-3">
                                        <small class="text-muted">
                                            <i class="fas fa-map-marker-alt me-1"></i>
                                            <%= hostel.getAddress() %>, <%= hostel.getCity() %>
                                        </small>
                                    </div>

                                    <div class="row text-center mb-3">
                                        <div class="col-4">
                                            <div class="fw-bold text-primary"><%= hostel.getTotalRooms() %></div>
                                            <small class="text-muted">Total Rooms</small>
                                        </div>
                                        <div class="col-4">
                                            <div class="fw-bold text-success"><%= hostel.getAvailableRooms() %></div>
                                            <small class="text-muted">Available</small>
                                        </div>
                                        <div class="col-4">
                                            <div class="fw-bold text-warning"><%= hostel.getTotalRooms() - hostel.getAvailableRooms() %></div>
                                            <small class="text-muted">Occupied</small>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <small class="text-muted">
                                            <strong>Room Type:</strong> <%= hostel.getRoomType() %>
                                        </small>
                                    </div>

                                    <div class="d-flex gap-2">
                                        <button class="btn btn-outline-primary btn-sm" onclick="editHostel(<%= hostel.getHostelId() %>)">
                                            <i class="fas fa-edit me-1"></i>Edit
                                        </button>
                                        <button class="btn btn-outline-info btn-sm" onclick="viewHostel(<%= hostel.getHostelId() %>)">
                                            <i class="fas fa-eye me-1"></i>View
                                        </button>
                                        <button class="btn btn-outline-danger btn-sm" onclick="deleteHostel(<%= hostel.getHostelId() %>, '<%= hostel.getHostelName() %>')">
                                            <i class="fas fa-trash me-1"></i>Delete
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    <% } %>
                </div>
            <% } %>
        </div>

        <!-- Profile Information -->
        <div class="row mt-5">
            <div class="col-lg-8">
                <div class="card dashboard-card">
                    <h4 class="card-title mb-4"><i class="fas fa-user-tie me-2"></i>Your Profile Information</h4>
                    <div class="row">
                        <div class="col-sm-6">
                            <p><strong>Full Name:</strong> <%= admin.getFullName() %></p>
                            <p><strong>Email:</strong> <%= admin.getEmail() %></p>
                        </div>
                        <div class="col-sm-6">
                            <p><strong>Phone:</strong> <%= admin.getPhone() %></p>
                            <p><strong>User Type:</strong> Hostel Owner</p>
                        </div>
                    </div>
                    <button class="btn btn-outline-primary" onclick="editProfile()">
                        <i class="fas fa-edit me-2"></i>Edit Profile
                    </button>
                </div>
            </div>

            <div class="col-lg-4">
                <div class="card dashboard-card">
                    <h5 class="card-title"><i class="fas fa-lightbulb me-2"></i>Business Tips</h5>
                    <ul class="list-unstyled">
                        <li class="mb-2"><i class="fas fa-check-circle text-success me-2"></i>Keep your hostel information updated</li>
                        <li class="mb-2"><i class="fas fa-check-circle text-success me-2"></i>Respond promptly to callback requests</li>
                        <li class="mb-2"><i class="fas fa-check-circle text-success me-2"></i>Add detailed facility descriptions</li>
                        <li class="mb-2"><i class="fas fa-check-circle text-success me-2"></i>Update room availability regularly</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="bg-dark text-white py-4 mt-5">
        <div class="container">
            <div class="row">
                <div class="col-lg-6">
                    <h5>Trace Your Place - Admin Panel</h5>
                    <p class="mb-0">Empowering hostel owners to connect with students.</p>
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
        function editProfile() {
            alert('Profile editing functionality will be implemented in the next version.');
        }

        function editHostel(hostelId) {
            window.location.href = 'edit-hostel.jsp?id=' + hostelId;
        }

        function viewHostel(hostelId) {
            window.location.href = 'hostel-details.jsp?id=' + hostelId;
        }

        function deleteHostel(hostelId, hostelName) {
            if (confirm('Are you sure you want to delete "' + hostelName + '"? This action cannot be undone.')) {
                // Create a form to submit delete request
                const form = document.createElement('form');
                form.method = 'POST';
                form.action = 'DeleteHostelServlet';

                const hostelIdInput = document.createElement('input');
                hostelIdInput.type = 'hidden';
                hostelIdInput.name = 'hostelId';
                hostelIdInput.value = hostelId;

                form.appendChild(hostelIdInput);
                document.body.appendChild(form);
                form.submit();
            }
        }
    </script>
</body>
</html>
