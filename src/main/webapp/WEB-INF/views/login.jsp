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

<div class="container login-container">
    <div class="card shadow">
        <div class="card-body p-4">
            <h3 class="text-center mb-4">Login</h3>
            <c:if test="${not empty msg}">
                <div class="alert alert-success text-center">
                    ${msg}
                </div>
            </c:if>

            <form action="processLogin" method="POST">
                <div class="mb-3">
                    <label class="form-label">Email address</label>
                    <input type="email" name="email" class="form-control" placeholder="example@mail.com" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password" name="password" class="form-control" placeholder="********" required>
                </div>
                <button type="submit" class="btn btn-primary w-100">Login</button>
            </form>
            <p class=" text-center error">${error}</p>
            <div class="mt-3 text-center">
                <p>Naya account hai? <a href="signup">Sign Up Karein</a></p>
                <a href="home" class="text-muted">Wapas Home Par Jayein</a>
            </div>
        </div>
    </div>
</div>


</body>
</html>