<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.traceyourplace.model.Admin" %>
<%
    // Check if user is logged in as admin
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null || !"admin".equals(session.getAttribute("userType"))) {
        response.sendRedirect("admin-login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add New Hostel - Trace Your Place</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
    <style>
        .add-hostel-header {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 2rem 0;
        }
        .form-section {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .form-control:focus, .form-select:focus {
            border-color: #f093fb;
            box-shadow: 0 0 0 0.2rem rgba(240, 147, 251, 0.25);
        }
        .btn-save {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            border: none;
            padding: 12px 30px;
            font-weight: 600;
        }
        .btn-save:hover {
            background: linear-gradient(135deg, #e084ec 0%, #e84857 100%);
        }
        .section-title {
            color: #f093fb;
            border-bottom: 2px solid #f093fb;
            padding-bottom: 0.5rem;
            margin-bottom: 1.5rem;
        }
        .facility-checkbox {
            margin: 0.25rem;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand fw-bold" href="admin-dashboard.jsp">🏠 Trace Your Place - Admin</a>
            <div class="navbar-nav ms-auto">
                <div class="dropdown">
                    <a class="nav-link dropdown-toggle text-white" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="fas fa-user-tie me-2"></i><%= admin.getFullName() %>
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="admin-dashboard.jsp">Dashboard</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="LogoutServlet">Logout</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </nav>

    <!-- Header -->
    <section class="add-hostel-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1 class="display-5 fw-bold">Add New Hostel</h1>
                    <p class="lead mb-0">Create a new hostel listing to connect with students</p>
                </div>
                <div class="col-md-4 text-end">
                    <i class="fas fa-plus-circle" style="font-size: 4rem; opacity: 0.3;"></i>
                </div>
            </div>
        </div>
    </section>

    <!-- Form Content -->
    <div class="container my-5">
        <!-- Messages -->
        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <%= request.getAttribute("errorMessage") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <form action="AddHostelServlet" method="post" id="addHostelForm">
            <!-- Basic Information -->
            <div class="form-section">
                <h3 class="section-title">Basic Information</h3>
                <div class="row">
                    <div class="col-md-8">
                        <div class="mb-3">
                            <label for="hostelName" class="form-label">Hostel Name *</label>
                            <input type="text" class="form-control" id="hostelName" name="hostelName" 
                                   placeholder="Enter hostel name" required>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="mb-3">
                            <label for="roomType" class="form-label">Room Type *</label>
                            <select class="form-select" id="roomType" name="roomType" required>
                                <option value="">Select room type</option>
                                <option value="Single">Single</option>
                                <option value="Double">Double</option>
                                <option value="Triple">Triple</option>
                                <option value="Dormitory">Dormitory</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div class="mb-3">
                    <label for="description" class="form-label">Description *</label>
                    <textarea class="form-control" id="description" name="description" rows="4" 
                              placeholder="Provide a detailed description of your hostel..." required></textarea>
                </div>

                <div class="row">
                    <div class="col-md-6">
                        <div class="mb-3">
                            <label for="rentPerMonth" class="form-label">Rent per Month (₹) *</label>
                            <input type="number" class="form-control" id="rentPerMonth" name="rentPerMonth" 
                                   placeholder="Enter monthly rent" min="1000" max="50000" required>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="mb-3">
                            <label for="totalRooms" class="form-label">Total Rooms *</label>
                            <input type="number" class="form-control" id="totalRooms" name="totalRooms" 
                                   placeholder="Total rooms" min="1" max="200" required>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="mb-3">
                            <label for="availableRooms" class="form-label">Available Rooms *</label>
                            <input type="number" class="form-control" id="availableRooms" name="availableRooms" 
                                   placeholder="Available rooms" min="0" max="200" required>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Location Information -->
            <div class="form-section">
                <h3 class="section-title">Location Information</h3>
                <div class="mb-3">
                    <label for="address" class="form-label">Complete Address *</label>
                    <textarea class="form-control" id="address" name="address" rows="3" 
                              placeholder="Enter complete address with landmarks..." required></textarea>
                </div>

                <div class="row">
                    <div class="col-md-4">
                        <div class="mb-3">
                            <label for="city" class="form-label">City *</label>
                            <input type="text" class="form-control" id="city" name="city" 
                                   placeholder="Enter city" required>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="mb-3">
                            <label for="state" class="form-label">State *</label>
                            <input type="text" class="form-control" id="state" name="state" 
                                   placeholder="Enter state" required>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="mb-3">
                            <label for="pincode" class="form-label">Pincode *</label>
                            <input type="text" class="form-control" id="pincode" name="pincode" 
                                   placeholder="Enter 6-digit pincode" pattern="[0-9]{6}" required>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Facilities and Amenities -->
            <div class="form-section">
                <h3 class="section-title">Facilities and Amenities</h3>
                <div class="mb-3">
                    <label class="form-label">Select Available Facilities *</label>
                    <div class="row">
                        <div class="col-md-3">
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="WiFi" id="facility1" name="facilityCheckbox">
                                <label class="form-check-label" for="facility1">WiFi</label>
                            </div>
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="AC" id="facility2" name="facilityCheckbox">
                                <label class="form-check-label" for="facility2">Air Conditioning</label>
                            </div>
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="Mess" id="facility3" name="facilityCheckbox">
                                <label class="form-check-label" for="facility3">Mess/Food</label>
                            </div>
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="Laundry" id="facility4" name="facilityCheckbox">
                                <label class="form-check-label" for="facility4">Laundry</label>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="Security" id="facility5" name="facilityCheckbox">
                                <label class="form-check-label" for="facility5">24x7 Security</label>
                            </div>
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="CCTV" id="facility6" name="facilityCheckbox">
                                <label class="form-check-label" for="facility6">CCTV Surveillance</label>
                            </div>
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="Parking" id="facility7" name="facilityCheckbox">
                                <label class="form-check-label" for="facility7">Parking</label>
                            </div>
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="Generator" id="facility8" name="facilityCheckbox">
                                <label class="form-check-label" for="facility8">Power Backup</label>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="Gym" id="facility9" name="facilityCheckbox">
                                <label class="form-check-label" for="facility9">Gym</label>
                            </div>
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="Library" id="facility10" name="facilityCheckbox">
                                <label class="form-check-label" for="facility10">Library/Study Room</label>
                            </div>
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="Recreation" id="facility11" name="facilityCheckbox">
                                <label class="form-check-label" for="facility11">Recreation Room</label>
                            </div>
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="Kitchen" id="facility12" name="facilityCheckbox">
                                <label class="form-check-label" for="facility12">Common Kitchen</label>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="Water Cooler" id="facility13" name="facilityCheckbox">
                                <label class="form-check-label" for="facility13">Water Cooler</label>
                            </div>
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="Hot Water" id="facility14" name="facilityCheckbox">
                                <label class="form-check-label" for="facility14">Hot Water</label>
                            </div>
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="Elevator" id="facility15" name="facilityCheckbox">
                                <label class="form-check-label" for="facility15">Elevator</label>
                            </div>
                            <div class="form-check facility-checkbox">
                                <input class="form-check-input" type="checkbox" value="Balcony" id="facility16" name="facilityCheckbox">
                                <label class="form-check-label" for="facility16">Balcony</label>
                            </div>
                        </div>
                    </div>
                </div>

                <input type="hidden" id="facilities" name="facilities">

                <div class="mb-3">
                    <label for="customFacilities" class="form-label">Additional Facilities</label>
                    <input type="text" class="form-control" id="customFacilities" 
                           placeholder="Enter any additional facilities (comma-separated)">
                </div>
            </div>

            <!-- College Information -->
            <div class="form-section">
                <h3 class="section-title">Nearby Educational Institutions</h3>
                <div class="mb-3">
                    <label for="nearColleges" class="form-label">Nearby Colleges/Universities *</label>
                    <textarea class="form-control" id="nearColleges" name="nearColleges" rows="4" 
                              placeholder="List nearby colleges, universities, and educational institutions (comma-separated)..." required></textarea>
                    <div class="form-text">This helps students find hostels near their institutions.</div>
                </div>
            </div>

            <!-- Additional Information -->
            <div class="form-section">
                <h3 class="section-title">Additional Information</h3>
                <div class="mb-3">
                    <label for="imageUrl" class="form-label">Hostel Image URL</label>
                    <input type="url" class="form-control" id="imageUrl" name="imageUrl" 
                           placeholder="Enter image URL (optional)">
                    <div class="form-text">Provide a URL for your hostel's main image (optional).</div>
                </div>
            </div>

            <!-- Submit Buttons -->
            <div class="form-section">
                <div class="d-flex justify-content-between">
                    <a href="admin-dashboard.jsp" class="btn btn-outline-secondary btn-lg">
                        <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
                    </a>
                    <div>
                        <button type="button" class="btn btn-outline-primary btn-lg me-3" onclick="previewHostel()">
                            <i class="fas fa-eye me-2"></i>Preview
                        </button>
                        <button type="submit" class="btn btn-save btn-primary btn-lg">
                            <i class="fas fa-save me-2"></i>Save Hostel
                        </button>
                    </div>
                </div>
            </div>
        </form>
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
        document.getElementById('addHostelForm').addEventListener('submit', function(e) {
            // Collect selected facilities
            const facilityCheckboxes = document.querySelectorAll('input[name="facilityCheckbox"]:checked');
            let facilities = Array.from(facilityCheckboxes).map(cb => cb.value);

            // Add custom facilities
            const customFacilities = document.getElementById('customFacilities').value;
            if (customFacilities.trim()) {
                const customArray = customFacilities.split(',').map(f => f.trim()).filter(f => f);
                facilities = facilities.concat(customArray);
            }

            if (facilities.length === 0) {
                e.preventDefault();
                alert('Please select at least one facility');
                return false;
            }

            document.getElementById('facilities').value = facilities.join(', ');

            // Validate available rooms <= total rooms
            const totalRooms = parseInt(document.getElementById('totalRooms').value);
            const availableRooms = parseInt(document.getElementById('availableRooms').value);

            if (availableRooms > totalRooms) {
                e.preventDefault();
                alert('Available rooms cannot be more than total rooms');
                return false;
            }
        });

        // Real-time validation for room numbers
        document.getElementById('availableRooms').addEventListener('input', function() {
            const totalRooms = parseInt(document.getElementById('totalRooms').value);
            const availableRooms = parseInt(this.value);

            if (availableRooms > totalRooms) {
                this.setCustomValidity('Available rooms cannot exceed total rooms');
            } else {
                this.setCustomValidity('');
            }
        });

        document.getElementById('totalRooms').addEventListener('input', function() {
            const availableRooms = parseInt(document.getElementById('availableRooms').value);
            const totalRooms = parseInt(this.value);

            if (availableRooms > totalRooms) {
                document.getElementById('availableRooms').value = totalRooms;
            }
        });

        function previewHostel() {
            alert('Preview functionality will be implemented in the next version.');
        }
    </script>
</body>
</html>
