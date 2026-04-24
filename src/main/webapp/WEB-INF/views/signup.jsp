<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Sign Up - SkyHigh Airways</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .signup-container { max-width: 500px; margin-top: 50px; }
    </style>
</head>
<body>

<div class="container signup-container">
    <div class="card shadow">
        <div class="card-body p-4">
            <h3 class="text-center mb-4">Create Account</h3>
            <form action="processSignup" method="POST"enctype="multipart/form-data">

                <div class="mb-3">
                    <label class="form-label">Full Name</label>
                    <input type="text" name="name" class="form-control" placeholder="Apna Naam" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Email address</label>
                    <input type="email" name="email" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Mobile Number</label>
                    <input type="text" name="mobile" class="form-control" maxlength="10" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password" name="password" class="form-control" required>
                </div>
                <div class="mb-3">
                        <label class="form-label">Upload Profile Image</label>
                        <input type="file" name="image" class="form-control" accept="image/*">
                    </div>

                <button type="submit" class="btn btn-success w-100">Sign Up</button>
            </form>
            <div class="mt-3 text-center">
                <p>Pehle se account hai? <a href="login">Login</a></p>
                <a href="home" class="text-muted">back To Home</a>
            </div>
        </div>
    </div>
</div>

</body>
</html>