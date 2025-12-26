<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CollegeFest | Home</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
     <style>
            body {
                font-family: 'Poppins', sans-serif;
                /* REPLACE THIS URL WITH YOUR IMAGE */
                background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)),
                           url('/images/background.jpg');
                background-size: cover;
                background-position: center;
                background-attachment: fixed;
                background-repeat: no-repeat;
                min-height: 100vh;
                color: white;
            }

            .navbar {
                background: rgba(76, 0, 255, 0.9) !important;
                backdrop-filter: blur(10px);
            }

            .content-section {
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(10px);
                border-radius: 15px;
                padding: 2rem;
                margin: 2rem 0;
                border: 1px solid rgba(255, 255, 255, 0.2);
            }

            .card {
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(10px);
                border: 1px solid rgba(255, 255, 255, 0.2);
                color: white;
            }
        </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand fw-bold" href="/">🎓 NMIET CollegeFest</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="/">Home</a>
                <a class="nav-link" href="/viewEvents">Events</a>
                <c:choose>
                    <c:when test="${not empty sessionScope.loggedInUser}">
                        <c:if test="${sessionScope.userRole == 'TEACHER'}">
                            <a class="nav-link" href="/addEvent">Add Event</a>
                        </c:if>
                        <a class="nav-link" href="/logout">Logout</a>
                    </c:when>
                    <c:otherwise>
                        <a class="nav-link" href="/login">Login</a>
                        <a class="nav-link" href="/signup">Sign Up</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="content-section text-center">
            <h1 class="display-4 fw-bold mb-4">Welcome to NMIET CollegeFest</h1>
            <p class="lead mb-4">Discover, Create and Celebrate Amazing College Events</p>
            <div class="mt-4">
                <a href="/viewEvents" class="btn btn-light btn-lg me-3">Explore Events</a>
                <c:if test="${sessionScope.userRole == 'TEACHER'}">
                    <a href="/addEvent" class="btn btn-outline-light btn-lg">Add Event</a>
                </c:if>
            </div>
        </div>

        <div class="content-section">
            <h2 class="text-center mb-4">Featured Events</h2>
            <div class="row">
                <div class="col-md-4 mb-4">
                    <div class="card h-100">
                        <div class="card-body text-center">
                            <h5 class="card-title">🎯 Tech Events</h5>
                            <p class="card-text">Hackathons, Workshops & Tech Talks</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="card h-100">
                        <div class="card-body text-center">
                            <h5 class="card-title">🎭 Cultural Events</h5>
                            <p class="card-text">Music, Dance & Drama Performances</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="card h-100">
                        <div class="card-body text-center">
                            <h5 class="card-title">⚽ Sports Events</h5>
                            <p class="card-text">Tournaments & Competitions</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <footer class="text-center mt-5 py-3">
        <div class="container">
            <p>© 2024 CollegeFest — Built with Spring Boot & JSP</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>