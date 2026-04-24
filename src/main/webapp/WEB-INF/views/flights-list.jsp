<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>

<head>
    <title>Available Flights</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/home">✈️ SkyHigh Airways</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <div class="navbar-nav me-auto">
                <a class="nav-link" href="${pageContext.request.contextPath}/home">Home</a>

            </div>

        </div>
    </div>
</nav>
<div class="container mt-5">
    <h2>Available Flights for ${searchTitle}</h2>
    <hr>

    <div class="row">
        <c:forEach var="f" items="${flights}">
            <div class="col-md-12 mb-3">
                <div class="card shadow-sm">
                    <div class="card-body d-flex justify-content-between align-items-center">
                        <div>
                            <h5 class="mb-0">${f.airlineName}</h5>
                            <small class="text-muted">Flight #${f.id}</small>
                        </div>
                        <div class="text-center">
                            <p class="mb-0 fw-bold">${f.source} ➔ ${f.destination}</p>
                            <p class="text-primary mb-0">
                                    ${f.formattedDepartureTime} ➝ ${f.formattedArrivalTime}
                                </p>
                            <p class="mb-0 text-secondary">
                                                    Available Seats: <span id="seat-count-${f.id}" class="fw-bold text-dark">${f.availableSeats}</span>
                                                </p>
                            <p class="mb-0 text-secondary">
                                                   Journey Time: <span id="seat-count-${f.id}" class="fw-bold text-dark">${f.journeyDuration}</span>
                                                </p>

                        </div>
                        <div class="text-end">
                            <h4 class="text-success">₹${f.price}</h4>

                            <c:choose>
                                <c:when test="${f.availableSeats > 0}">
                                    <a href="${pageContext.request.contextPath}/bookFlight?id=${f.id}" class="btn btn-warning">Book Now</a>
                                </c:when>
                                <c:otherwise>
                                    <button class="btn btn-danger" disabled>Sold Out</button>
                                </c:otherwise>
                            </c:choose>


                            </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>
</div> <script>
        function refreshSeats(flightId) {
            fetch('${pageContext.request.contextPath}/getUpdatedSeats?id=' + flightId)
                .then(response => response.json())
                .then(data => {
                    const seatElement = document.getElementById('seat-count-' + flightId);
                    if(seatElement) {
                        seatElement.innerText = data;
                    }

                    if(data <= 0) {
                        let btn = document.querySelector(`a[href*="id=${flightId}"]`);
                        if(btn) {
                            btn.outerHTML = '<button class="btn btn-danger" disabled>Sold Out</button>';
                        }
                    }
                });
        }

        // --- Real-time Magic ---
        // Har 5 second mein saari flights ki seats update karne ke liye ye loop chalayein
        setInterval(() => {
            // Ye dhundega ki page par kitne seat-count spans hain
            document.querySelectorAll('[id^="seat-count-"]').forEach(span => {
                const fId = span.id.split('-')[2]; // ID se flight number nikalna
                refreshSeats(fId); // Server se naya data mangwana
            });
        }, 5000); // 5000ms = 5 seconds
    </script>

</body>
</html>