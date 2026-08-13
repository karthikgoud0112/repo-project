<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trace Your Place - Find Your Perfect Hostel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
    <style>
        .hero-section {
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://images.unsplash.com/photo-1555854877-bab0e460b1e5?ixlib=rb-4.0.3') center/cover;
            height: 100vh;
            display: flex;
            align-items: center;
            color: white;
        }
        .feature-card {
            transition: transform 0.3s;
            border: none;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .feature-card:hover {
            transform: translateY(-5px);
        }
        .btn-primary {
            background: #007bff;
            border: none;
            padding: 12px 30px;
            font-weight: 600;
        }
        .btn-outline-primary {
            border: 2px solid #007bff;
            padding: 12px 30px;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark fixed-top">
        <div class="container">
            <a class="navbar-brand fw-bold fs-3" href="#">
                🏠 Trace Your Place
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="#home">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#features">Features</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#about">About</a>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                            Login
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="student-login.jsp">Student Login</a></li>
                            <li><a class="dropdown-item" href="admin-login.jsp">Hostel Owner Login</a></li>
                        </ul>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                            Register
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="student-registration.jsp">Student Registration</a></li>
                            <li><a class="dropdown-item" href="admin-registration.jsp">Hostel Owner Registration</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section id="home" class="hero-section">
        <div class="container text-center">
            <h1 class="display-3 fw-bold mb-4">Find Your Perfect Hostel Near Your College</h1>
            <p class="lead mb-5">Discover comfortable and affordable accommodations tailored for students. Commission-free platform connecting students with trusted hostel owners.</p>
            <div class="d-flex gap-3 justify-content-center flex-wrap">
                <a href="student-registration.jsp" class="btn btn-primary btn-lg">Find Hostels</a>
                <a href="admin-registration.jsp" class="btn btn-outline-primary btn-lg">List Your Hostel</a>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section id="features" class="py-5 bg-light">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="display-5 fw-bold">Why Choose Trace Your Place?</h2>
                <p class="lead text-muted">Your trusted platform for hostel accommodation</p>
            </div>
            <div class="row g-4">
                <div class="col-lg-4 col-md-6">
                    <div class="card feature-card h-100 text-center p-4">
                        <div class="card-body">
                            <div class="bg-primary text-white rounded-circle d-inline-flex align-items-center justify-content-center mb-3" style="width: 80px; height: 80px;">
                                <i class="fas fa-search fs-2"></i>
                            </div>
                            <h4>Smart Search</h4>
                            <p class="text-muted">Find hostels by city or college name with our intelligent search system.</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="card feature-card h-100 text-center p-4">
                        <div class="card-body">
                            <div class="bg-success text-white rounded-circle d-inline-flex align-items-center justify-content-center mb-3" style="width: 80px; height: 80px;">
                                <i class="fas fa-money-bill-slash fs-2"></i>
                            </div>
                            <h4>Commission Free</h4>
                            <p class="text-muted">Connect directly with hostel owners without any commission charges.</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="card feature-card h-100 text-center p-4">
                        <div class="card-body">
                            <div class="bg-info text-white rounded-circle d-inline-flex align-items-center justify-content-center mb-3" style="width: 80px; height: 80px;">
                                <i class="fas fa-phone-alt fs-2"></i>
                            </div>
                            <h4>Direct Contact</h4>
                            <p class="text-muted">Request callbacks from hostel owners for immediate assistance.</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="card feature-card h-100 text-center p-4">
                        <div class="card-body">
                            <div class="bg-warning text-white rounded-circle d-inline-flex align-items-center justify-content-center mb-3" style="width: 80px; height: 80px;">
                                <i class="fas fa-shield-alt fs-2"></i>
                            </div>
                            <h4>Verified Listings</h4>
                            <p class="text-muted">All hostels are verified and managed by registered owners.</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="card feature-card h-100 text-center p-4">
                        <div class="card-body">
                            <div class="bg-danger text-white rounded-circle d-inline-flex align-items-center justify-content-center mb-3" style="width: 80px; height: 80px;">
                                <i class="fas fa-map-marker-alt fs-2"></i>
                            </div>
                            <h4>Location Based</h4>
                            <p class="text-muted">Find hostels near your college or preferred location.</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="card feature-card h-100 text-center p-4">
                        <div class="card-body">
                            <div class="bg-secondary text-white rounded-circle d-inline-flex align-items-center justify-content-center mb-3" style="width: 80px; height: 80px;">
                                <i class="fas fa-star fs-2"></i>
                            </div>
                            <h4>Quality Assured</h4>
                            <p class="text-muted">Detailed hostel information with facilities and amenities.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- About Section -->
    <section id="about" class="py-5">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6">
                    <h2 class="display-5 fw-bold mb-4">About Trace Your Place</h2>
                    <p class="lead">We understand the challenges students face when searching for suitable accommodation near their colleges. Trace Your Place is designed to bridge the gap between students and hostel owners, providing a seamless platform for finding and listing hostel accommodations.</p>
                    <ul class="list-unstyled">
                        <li class="mb-2"><i class="fas fa-check-circle text-success me-2"></i> Easy registration for students and hostel owners</li>
                        <li class="mb-2"><i class="fas fa-check-circle text-success me-2"></i> Comprehensive hostel listings with detailed information</li>
                        <li class="mb-2"><i class="fas fa-check-circle text-success me-2"></i> Direct communication between students and owners</li>
                        <li class="mb-2"><i class="fas fa-check-circle text-success me-2"></i> No hidden charges or commissions</li>
                    </ul>
                </div>
                <div class="col-lg-6">
                    <img src="https://images.unsplash.com/photo-1522202176988-66273c2fd55f?ixlib=rb-4.0.3" alt="Students" class="img-fluid rounded shadow">
                </div>
            </div>
        </div>
    </section>

    <!-- Call to Action -->
    <section class="py-5 bg-primary text-white">
        <div class="container text-center">
            <h2 class="display-5 fw-bold mb-4">Ready to Find Your Perfect Hostel?</h2>
            <p class="lead mb-4">Join thousands of students who have found their ideal accommodation through our platform.</p>
            <div class="d-flex gap-3 justify-content-center flex-wrap">
                <a href="student-registration.jsp" class="btn btn-light btn-lg text-primary fw-bold">Get Started as Student</a>
                <a href="admin-registration.jsp" class="btn btn-outline-light btn-lg">Register as Hostel Owner</a>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-dark text-white py-4">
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

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Font Awesome -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/js/all.min.js"></script>
</body>
</html>
