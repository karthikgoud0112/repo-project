<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.traceyourplace.model.Student" %>
<%
    // Check if user is logged in as student
    Student student = (Student) session.getAttribute("student");
    if (student == null || !"student".equals(session.getAttribute("userType"))) {
        response.sendRedirect("student-login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard - Trace Your Place</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
    <style>
        .dashboard-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem 0;
        }
        .welcome-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px;
            padding: 2rem;
        }
        .action-card {
            transition: all 0.3s ease;
            border: none;
            border-radius: 15px;
            overflow: hidden;
        }
        .action-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.15);
        }
        .feature-icon {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1rem;
            font-size: 2rem;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand fw-bold" href="#">🏠 Trace Your Place</a>
            <div class="navbar-nav ms-auto">
                <div class="dropdown">
                    <a class="nav-link dropdown-toggle text-white" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="fas fa-user me-2"></i><%= student.getFullName() %>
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
                    <h1 class="display-5 fw-bold">Welcome back, <%= student.getFullName() %>!</h1>
                    <p class="lead mb-0">Find the perfect hostel near <%= student.getCollegeName() %></p>
                </div>
                <div class="col-md-4 text-end">
                    <i class="fas fa-graduation-cap" style="font-size: 4rem; opacity: 0.3;"></i>
                </div>
            </div>
        </div>
    </section>

    <!-- Dashboard Content -->
    <div class="container my-5">
        <!-- Welcome Card -->
        <div class="welcome-card mb-4">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h3 class="mb-3">Ready to find your ideal hostel?</h3>
                    <p class="mb-4">Search through hundreds of verified hostels near your college and connect directly with owners.</p>
                    <a href="SearchHostelServlet" class="btn btn-light btn-lg">
                        <i class="fas fa-search me-2"></i>Search Hostels Now
                    </a>
                </div>
                <div class="col-md-4 text-center">
                    <i class="fas fa-home" style="font-size: 6rem; opacity: 0.3;"></i>
                </div>
            </div>
        </div>

        <!-- Quick Actions -->
        <div class="row g-4 mb-5">
            <div class="col-lg-4 col-md-6">
                <div class="card action-card h-100">
                    <div class="card-body text-center p-4">
                        <div class="feature-icon bg-primary text-white">
                            <i class="fas fa-search"></i>
                        </div>
                        <h4 class="card-title">Search by City</h4>
                        <p class="card-text text-muted">Find hostels in your preferred city with advanced filters.</p>
                        <form action="SearchHostelServlet" method="post" class="d-inline">
                            <input type="hidden" name="searchType" value="city">
                            <div class="input-group mb-3">
                                <input type="text" name="searchValue" class="form-control" placeholder="Enter city name" required>
                                <button type="submit" class="btn btn-primary">Search</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-lg-4 col-md-6">
                <div class="card action-card h-100">
                    <div class="card-body text-center p-4">
                        <div class="feature-icon bg-success text-white">
                            <i class="fas fa-university"></i>
                        </div>
                        <h4 class="card-title">Search by College</h4>
                        <p class="card-text text-muted">Find hostels near your college or university.</p>
                        <form action="SearchHostelServlet" method="post" class="d-inline">
                            <input type="hidden" name="searchType" value="college">
                            <div class="input-group mb-3">
                                <input type="text" name="searchValue" class="form-control" placeholder="Enter college name" required>
                                <button type="submit" class="btn btn-success">Search</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-lg-4 col-md-6">
                <div class="card action-card h-100">
                    <div class="card-body text-center p-4">
                        <div class="feature-icon bg-info text-white">
                            <i class="fas fa-list"></i>
                        </div>
                        <h4 class="card-title">Browse All Hostels</h4>
                        <p class="card-text text-muted">Explore all available hostels in our database.</p>
                        <a href="SearchHostelServlet" class="btn btn-info">
                            <i class="fas fa-eye me-2"></i>View All Hostels
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Profile Information -->
        <div class="row">
            <div class="col-lg-8">
                <div class="card dashboard-card">
                    <h4 class="card-title mb-4"><i class="fas fa-user me-2"></i>Your Profile Information</h4>
                    <div class="row">
                        <div class="col-sm-6">
                            <p><strong>Full Name:</strong> <%= student.getFullName() %></p>
                            <p><strong>Email:</strong> <%= student.getEmail() %></p>
                        </div>
                        <div class="col-sm-6">
                            <p><strong>Phone:</strong> <%= student.getPhone() %></p>
                            <p><strong>College:</strong> <%= student.getCollegeName() %></p>
                        </div>
                    </div>
                    <button class="btn btn-outline-primary" onclick="editProfile()">
                        <i class="fas fa-edit me-2"></i>Edit Profile
                    </button>
                </div>
            </div>

            <div class="col-lg-4">
                <div class="card dashboard-card">
                    <h5 class="card-title"><i class="fas fa-lightbulb me-2"></i>Quick Tips</h5>
                    <ul class="list-unstyled">
                        <li class="mb-2"><i class="fas fa-check-circle text-success me-2"></i>Use specific college names for better results</li>
                        <li class="mb-2"><i class="fas fa-check-circle text-success me-2"></i>Request callbacks for direct communication</li>
                        <li class="mb-2"><i class="fas fa-check-circle text-success me-2"></i>Check facilities and amenities carefully</li>
                        <li class="mb-2"><i class="fas fa-check-circle text-success me-2"></i>Compare prices and locations</li>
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
        function editProfile() {
            alert('Profile editing functionality will be implemented in the next version.');
        }
    </script>
</body>
</html>
