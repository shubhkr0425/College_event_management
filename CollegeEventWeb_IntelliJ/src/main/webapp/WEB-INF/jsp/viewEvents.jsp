<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Events - CollegeFest</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #f8f9fa;
            padding: 2rem 0;
        }
        .event-card {
            transition: transform 0.2s;
        }
        .event-card:hover {
            transform: translateY(-5px);
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container">
            <a class="navbar-brand" href="/">🎓 CollegeFest</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="/">Home</a>
                <c:if test="${userRole == 'TEACHER'}">
                    <a class="nav-link" href="/addEvent">Add Event</a>
                </c:if>
                <a class="nav-link" href="/logout">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <h2 class="text-center mb-4">College Events</h2>

        <c:if test="${empty events}">
            <div class="alert alert-info text-center">
                No events found.
                <c:if test="${userRole == 'TEACHER'}">
                    <a href="/addEvent" class="alert-link">Add the first event!</a>
                </c:if>
            </div>
        </c:if>

        <div class="row">
            <c:forEach var="event" items="${events}">
                <div class="col-md-6 mb-4">
                    <div class="card event-card h-100">
                        <div class="card-body">
                            <h5 class="card-title">${event.name}</h5>
                            <p class="card-text">
                                <strong>Date:</strong> ${event.date}<br>
                                <strong>Location:</strong> ${event.location}<br>
                                <strong>Description:</strong> ${event.description}
                            </p>
                        </div>
                        <div class="card-footer">
                            <c:if test="${userRole == 'TEACHER'}">
                                <a href="/viewRegistrations/${event.id}" class="btn btn-info btn-sm me-2">
                                    📋 Registrations (${event.registrationCount})
                                </a>
                                <form action="/deleteEvent" method="post" class="d-inline">
                                    <input type="hidden" name="eventId" value="${event.id}">
                                    <button type="submit" class="btn btn-danger btn-sm"
                                            onclick="return confirm('Delete event: ${event.name}?')">
                                        🗑 Delete
                                    </button>
                                </form>
                            </c:if>
                            <c:if test="${userRole == 'STUDENT'}">
                                <c:choose>
                                    <c:when test="${registered_[event.id]}">
                                        <span class="badge bg-success">✅ Already Registered</span>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="/registerEvent/${event.id}" class="btn btn-primary btn-sm">📝 Register Now</a>
                                    </c:otherwise>
                                </c:choose>
                            </c:if>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>

        <c:if test="${not empty success}">
            <div class="alert alert-success mt-3">${success}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-danger mt-3">${error}</div>
        </c:if>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>