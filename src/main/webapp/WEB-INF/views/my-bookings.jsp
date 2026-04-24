<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<table class="table table-striped table-hover shadow-sm">
    <thead class="table-dark">
        <tr>
            <th>Booking ID</th>
            <th>Flight ID</th> <th>Action</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="booking" items="${userBookings}">
            <tr>
                <td>${booking.bookingId}</td>
                <td>Flight #${booking.flightId}</td> <td>
                    <div class="mt-4">
                        <h4>Kya aap ticket cancel karna chahte hain?</h4>
                        <a href="${pageContext.request.contextPath}/cancelBooking/${booking.bookingId}/${booking.flightId}"
                           class="btn btn-danger"
                           onclick="return confirm('Confirm: Kya aap waqayi ye ticket cancel karna chahte hain?')">
                           Cancel This Ticket
                        </a>
                    </div>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>