<%@ page isELIgnored="false" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>

<head>
    <title>Booking Confirmed</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .ticket-card { border: 2px dashed #0d6efd; border-radius: 15px; }
    </style>
</head>

<body class="bg-light">

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/home">✈️ SkyHigh Airways</a>
    </div>
</nav>

<div class="container mt-5">

    <!-- HEADER -->
    <div class="text-center mb-4">
        <h2 class="text-success">🎉 Booking Successful!</h2>
        <p>Aapka ticket confirm ho gaya hai.</p>
    </div>

    <!-- TICKET CARD -->
    <div class="card ticket-card mx-auto" style="max-width: 600px;">
        <div class="card-body">

            <!-- TOP -->
            <div class="row">
                <div class="col-8">
                    <h4>SKYHIGH AIRWAYS</h4>
                    <p class="text-muted">Boarding Pass</p>
                </div>
                <div class="col-4 text-end">
                    <h5 class="text-primary">ID: ${booking.bookingId}</h5>
                </div>
            </div>

            <hr>

            <!-- PASSENGER -->
            <div class="row">
                <div class="col-6">
                    <label class="small text-muted">PASSENGER</label>
                    <p class="fw-bold">${booking.passengerName}</p>
                </div>
                <div class="col-6 text-end">
                    <label class="small text-muted">STATUS</label>
                    <p class="text-success fw-bold">${booking.status}</p>
                </div>
            </div>

            <hr>

            <!-- ROUTE -->
            <div class="text-center">
                <h5 class="fw-bold">
                    ${booking.flight.source} ➔ ${booking.flight.destination}
                </h5>
            </div>

            <!-- TIME -->
            <div class="row mt-3">
                <div class="col-6">
                    <label class="small text-muted">DEPARTURE</label>
                    <p class="fw-bold">${booking.flight.formattedDepartureTime}</p>
                </div>
                <div class="col-6 text-end">
                    <label class="small text-muted">ARRIVAL</label>
                    <p class="fw-bold">${booking.flight.formattedArrivalTime}</p>
                </div>
            </div>

            <!-- DURATION -->
            <div class="text-center mt-2">
                <label class="small text-muted">JOURNEY TIME</label>
                <p class="fw-bold text-primary">
                    ${booking.flight.journeyDuration}
                </p>
            </div>

        </div>
    </div>

    <!-- BUTTONS -->
    <div class="text-center mt-4">

        <a href="${pageContext.request.contextPath}/downloadTicket/${booking.bookingId}"
           class="btn btn-success">
            📥 Download Ticket
        </a>

        <a href="${pageContext.request.contextPath}/"
           class="btn btn-outline-primary">
            New Booking
        </a>
    </div>

</div>

<!-- CANCEL -->
<div class="container text-center mt-4">
    <h4>Do you want to cancel your ticket?</h4>

    <!-- 🔥 FIXED LINE -->
    <a href="${pageContext.request.contextPath}/cancelBooking/${booking.bookingId}/${booking.flight.id}"
       class="btn btn-danger"
       onclick="return confirm('Confirm: Kya aap waqayi ye ticket cancel karna chahte hain?')">
        Cancel This Ticket
    </a>

    <a href="${pageContext.request.contextPath}/home" class="btn btn-primary">
        Go to Home
    </a>
</div>

</body>
</html>
