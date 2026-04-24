<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Bookings</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow">
        <div class="card-header bg-primary text-white">
            <h3 class="mb-0">All Bookings</h3>
        </div>
        <div class="card-body">

            <c:if test="${not empty msg}">
                <div class="alert alert-success">${msg}</div>
            </c:if>

            <table class="table table-hover">
                <thead class="thead-dark">
                    <tr>
                        <th>Booking ID</th>
                        <th>Name</th>
                        <th>EmailId</th>
                        <th>Flight ID</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="booking" items="${userBookings}">
                        <tr>
                            <td>${booking.bookingId}</td>

                            <!-- 👇 NEW USER DETAILS -->
                            <td>${booking.passengerName}</td>
                            <td>${booking.user.email}</td>


                            <td>Flight #${booking.flightId}</td>

                            <td>
                                <span class="badge badge-success">Confirmed</span>
                            </td>

                            <td>
                                <a href="${pageContext.request.contextPath}/cancelBooking/${booking.bookingId}/${booking.flightId}"
                                   class="btn btn-danger btn-sm"
                                   onclick="return confirm('Kya aap waqayi ticket cancel karna chahte hain?')">
                                   Cancel Ticket
                                </a>
                            </td>
                        </tr>
                    </c:forEach>

                </tbody>
            </table>

            <div class="mt-3">
                <a href="${pageContext.request.contextPath}/home" class="btn btn-secondary">Back to Home</a>
            </div>
        </div>
    </div>
</div>

</body>
</html>