<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Event Registrations - CollegeFest</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #f8f9fa;
            padding: 2rem 0;
        }
        .registration-card {
            transition: transform 0.2s;
        }
        .registration-card:hover {
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container">
            <a class="navbar-brand" href="/">🎓 CollegeFest</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="/viewEvents">Back to Events</a>
                <a class="nav-link" href="/logout">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2>Registrations for: ${event.name}</h2>
            <span class="badge bg-primary fs-6">Total: ${registrationCount} students</span>
        </div>

        <c:if test="${empty registrations}">
            <div class="alert alert-info text-center">
                <h4>No registrations yet</h4>
                <p>No students have registered for this event.</p>
            </div>
        </c:if>

        <c:if test="${not empty registrations}">
            <div class="row">
                <c:forEach var="reg" items="${registrations}">
                    <div class="col-md-6 mb-4">
                        <div class="card registration-card h-100">
                            <div class="card-header d-flex justify-content-between align-items-center">
                                <strong>${reg.student.name}</strong>
                                <small class="text-muted">
                                    ${reg.registrationDate.toLocalDate()}
                                </small>
                            </div>
                            <div class="card-body">
                                <p><strong>Email:</strong> ${reg.student.email}</p>
                                <p><strong>Department:</strong> ${reg.department}</p>
                                <p><strong>Year:</strong> ${reg.year}</p>
                                <p><strong>Phone:</strong> ${reg.phone}</p>
                                <p><strong>Skills:</strong> ${reg.skills}</p>
                                <p><strong>Expectations:</strong> ${reg.expectations}</p>
                            </div>
                            <div class="card-footer">
                                <div class="btn-group w-100">
                                    <a href="/editRegistration/${reg.id}" class="btn btn-warning btn-sm">Edit</a>
                                    <form action="/deleteRegistration/${reg.id}" method="post" class="d-inline">
                                        <button type="submit" class="btn btn-danger btn-sm"
                                                onclick="return confirm('Delete registration for ${reg.student.name}?')">
                                            Delete
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>

        <c:if test="${not empty success}">
            <div class="alert alert-success mt-3">${success}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-danger mt-3">${error}</div>
        </c:if>
    </div>
</body>
</html>