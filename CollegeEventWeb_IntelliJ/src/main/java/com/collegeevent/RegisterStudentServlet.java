package com.collegeevent;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;

@WebServlet(name = "RegisterStudentServlet", urlPatterns = {"/registerStudent"})
public class RegisterStudentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String dept = request.getParameter("department");

        try (Connection conn = Database.getConnection()) {
            String sql = "INSERT INTO students(name, email, department) VALUES (?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, dept);
            ps.executeUpdate();
            response.sendRedirect("index.jsp");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
