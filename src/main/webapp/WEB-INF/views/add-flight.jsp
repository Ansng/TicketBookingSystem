<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - SkyHigh Airways</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .login-container { max-width: 400px; margin-top: 100px; }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
    <div class="container">

        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/home">✈️ SkyHigh Airways</a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">

            <!-- LEFT SIDE -->
            <div class="navbar-nav me-auto">

                <a class="nav-link" href="${pageContext.request.contextPath}/home">Home</a>

                <a class="nav-link" href="${pageContext.request.contextPath}/showAll-availableSeats">
                    <span class="badge bg-warning text-dark">Live</span> View Availability
                </a>

                <!-- 🔥 ADMIN BUTTON YAHI ADD KAREN -->
                <c:if test="${not empty sessionScope.admin}">
                    <a class="nav-link text-warning fw-bold"
                       href="${pageContext.request.contextPath}/admin/dashboard">
                       👑 Admin Panel
                    </a>
                </c:if>

                <!-- My Bookings -->
                <c:if test="${not empty sessionScope.user}">
                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/view-my-bookings">
                       My Bookings
                    </a>
                </c:if>

                <c:if test="${not empty sessionScope.admin}">
                    <a class="nav-link"
                    href="${pageContext.request.contextPath}/admin/add-flight">
                         Add Flight
                    </a>
                </c:if>


            </div>

            <!-- RIGHT SIDE -->
            <div class="navbar-nav ms-auto">

                <!-- ❌ Not logged in -->
                <c:if test="${empty sessionScope.user}">
                    <a class="nav-link" href="${pageContext.request.contextPath}/login">Login</a>
                    <a class="nav-link" href="${pageContext.request.contextPath}/signup">Signup</a>
                </c:if>

                <!-- ✅ Logged in -->
                <c:if test="${not empty sessionScope.user}">

                    <!-- 👤 Profile Image -->
                    <img src="${pageContext.request.contextPath}/images/${sessionScope.user.imageName}"
                         width="40" height="40"
                         style="border-radius:50%; object-fit:cover; margin-right:10px;"
                         />

                    <!-- 👋 Name -->
                    <span class="navbar-text text-white me-3">
                        Welcome ${sessionScope.user.name}
                    </span>

                    <a class="nav-link" href="${pageContext.request.contextPath}/logout">Logout</a>

                </c:if>


            </div>

        </div>
    </div>
</nav>
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow-lg border-0 rounded-4">
                <div class="card-header bg-dark text-white text-center rounded-top-4">
                    <h4 class="mb-0">✈️ Add New Flight</h4>
                </div>

                <div class="card-body p-4">

                    <form action="${pageContext.request.contextPath}/admin/save-flight" method="post">

                        <div class="mb-3">
                            <label class="form-label">Airline Name</label>
                            <input type="text" name="airlineName" class="form-control" placeholder="e.g. Indigo" required>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Source</label>
                                <input type="text" name="source" class="form-control" placeholder="From City" required>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Destination</label>
                                <input type="text" name="destination" class="form-control" placeholder="To City" required>
                            </div>
                        </div>

                        <!-- 🛫 Departure -->
                        <div class="mb-3">
                            <label class="form-label">Departure Time</label>
                            <input type="datetime-local" name="departureTime" class="form-control" required>
                        </div>

                        <!-- 🛬 Arrival -->
                        <div class="mb-3">
                            <label class="form-label">Arrival Time</label>
                            <input type="datetime-local" name="arrivalTime" class="form-control" required>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Price (₹)</label>
                                <input type="number" name="price" class="form-control" placeholder="5000" required>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Available Seats</label>
                                <input type="number" name="availableSeats" class="form-control" placeholder="50" required>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-success w-100 fw-bold">
                            ➕ Add Flight
                        </button>

                    </form>

                    <!-- ✅ Success Message -->
                    <c:if test="${not empty msg}">
                        <div class="alert alert-success mt-3 text-center">
                            ${msg}
                        </div>
                    </c:if>

                </div>
            </div>

        </div>
    </div>
</div>
</body>
</html>
