<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Registration - CollegeFest</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 2rem 0;
        }
        .edit-container {
            background: white;
            border-radius: 10px;
            padding: 2rem;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="edit-container">
                    <h2 class="text-center mb-4">Edit Registration</h2>

                    <div class="card mb-4">
                        <div class="card-body">
                            <h5 class="card-title">Student Information</h5>
                            <p><strong>Name:</strong> ${registration.student.name}</p>
                            <p><strong>Email:</strong> ${registration.student.email}</p>
                            <p><strong>Event:</strong> ${registration.event.name}</p>
                        </div>
                    </div>

                    <form action="/updateRegistration/${registration.id}" method="post">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Department *</label>
                                <input type="text" name="department" class="form-control"
                                       value="${registration.department}" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Academic Year *</label>
                                <select name="year" class="form-control" required>
                                    <option value="First Year" ${registration.year == 'First Year' ? 'selected' : ''}>First Year</option>
                                    <option value="Second Year" ${registration.year == 'Second Year' ? 'selected' : ''}>Second Year</option>
                                    <option value="Third Year" ${registration.year == 'Third Year' ? 'selected' : ''}>Third Year</option>
                                    <option value="Fourth Year" ${registration.year == 'Fourth Year' ? 'selected' : ''}>Fourth Year</option>
                                    <option value="Post Graduate" ${registration.year == 'Post Graduate' ? 'selected' : ''}>Post Graduate</option>
                                </select>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Phone Number *</label>
                            <input type="tel" name="phone" class="form-control"
                                   value="${registration.phone}" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Skills & Interests</label>
                            <textarea name="skills" class="form-control" rows="3">${registration.skills}</textarea>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Expectations *</label>
                            <textarea name="expectations" class="form-control" rows="3" required>${registration.expectations}</textarea>
                        </div>

                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-primary">Update Registration</button>
                            <a href="/viewRegistrations/${registration.event.id}" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>