<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>

<html>
<head>
    <title>Flight Seat Status</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/home">✈️ SkyHigh Airways</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <div class="navbar-nav me-auto">
                <a class="nav-link" href="home">Home</a>
                <a class="nav-link" href="showAll-availableSeats">
                    <span class="badge bg-warning text-dark">Live</span> View Availability
                </a>
            </div>

        </div>
    </div>
</nav>
<div class="container mt-5">
    <div class="card shadow">
        <div class="card-header bg-primary text-white">
            <h3 class="mb-0">Live Flight Seat Availability</h3>
        </div>
        <div class="card-body">
            <table class="table table-hover table-bordered text-center">
                <thead class="table-dark">
                    <tr>
                        <th>Flight ID</th>
                        <th>Airline</th>
                        <th>Route</th>
                        <th>Departure Time</th>
                        <th>Arrival Time</th>
                        <th class="bg-warning text-dark">Available Seats</th>

                        <c:if test="${not empty admin}">
                                   <td>
                                           <!-- your buttons like add/edit/delete -->
                                           <a href="${pageContext.request.contextPath}/admin/addSeat/${f.id}" class="btn btn-success btn-sm">
                                               Add/Subtract
                                           </a>
                                       </td>
                                </c:if>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="f" items="${flightList}">
                        <tr>
                            <td>${f.id}</td>
                            <td><strong>${f.airlineName}</strong></td>
                            <td>${f.source} ➔ ${f.destination}</td>
                            <td>${f.formattedDepartureTime}</td>
                            <td>${f.formattedArrivalTime}</td>

                            <td>
                                <%-- Agar seats kam hain toh red dikhane ke liye logic --%>
                                <span class="badge ${f.availableSeats < 10 ? 'bg-danger' : 'bg-success'} fs-6">
                                    ${f.availableSeats}
                                </span>
                            </td>

                            <!-- 🔥 ADMIN COLUMN -->
                                <td>
                                    <c:if test="${not empty sessionScope.admin}">
                                        <a href="${pageContext.request.contextPath}/admin/addSeat/${f.id}"
                                           class="btn btn-success btn-sm">➕</a>

                                        <a href="${pageContext.request.contextPath}/admin/removeSeat/${f.id}"
                                           class="btn btn-danger btn-sm">➖</a>
                                    </c:if>
                                </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>