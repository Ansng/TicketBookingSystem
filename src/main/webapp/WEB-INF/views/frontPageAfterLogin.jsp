<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SkyHigh Airways | Book Your Flight</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .hero-section {
            background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)),
                        url('https://images.unsplash.com/photo-1436491865332-7a61a109c0f2?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            height: 80vh;
            display: flex;
            align-items: center;
            color: white;
        }
        .search-box {
            background: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 10px;
            color: #333;
            box-shadow: 0px 10px 30px rgba(0,0,0,0.3);
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
    <div class="container">
        <a class="navbar-brand fw-bold" href="Myhome">✈️ SkyHigh Airways</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <div class="navbar-nav me-auto">
                <a class="nav-link" href="Myhome">Home</a>
                <a class="nav-link" href="showAll-availableSeats">
                    <span class="badge bg-warning text-dark">Live</span> View Availability
                </a>
                <c:if test="${user != null}">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/view-my-bookings">My Bookings</a>
                    </li>
                </c:if>
            </div>

        </div>
    </div>
</nav>

<section class="hero-section">
    <div class="container">
    <c:if test="${not empty sessionScope.user}">
                <div class="alert alert-success text-center">
                    Welcome ${sessionScope.user.name} 👋
                </div>
            </c:if>
        <div class="row">
            <div class="col-md-6 mb-4">
                <h1 class="display-4 fw-bold">Duniya Ki Sair, <br>Ab Hamare Saath!</h1>
                <p class="lead">Saste flights aur behtareen service ka wada.</p>
            </div>
            <div class="col-md-6">
                <div class="search-box">
                    <h4 class="mb-4">Search Flights</h4>
                    <form action="searchFlights" method="GET">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Kahan Se (From)</label>
                                <input type="text" class="form-control" name="source" placeholder="City Name" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Kahan Tak (To)</label>
                                <input type="text" class="form-control" name="destination" placeholder="City Name" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Date</label>
                                <input type="date" class="form-control" name="travelDate" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Passengers</label>
                                <select class="form-select" name="passengers">
                                    <option value="1">1 Adult</option>
                                    <option value="2">2 Adults</option>
                                </select>
                            </div>
                            <div class="col-12 mt-4">
                                <button type="submit" class="btn btn-primary btn-lg w-100">Find Flights 🔍</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section>

<footer class="bg-dark text-white text-center py-3 mt-auto">
    <p>&copy; 2026 SkyHigh Airways | Sab Haq Surakshit Hain</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>