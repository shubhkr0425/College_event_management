package com.collegeevent;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;

@WebServlet(name = "AddEventServlet", urlPatterns = {"/addEvent"})
public class AddEventServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("name");
        String date = request.getParameter("date");
        String venue = request.getParameter("venue");
        String description = request.getParameter("description");

        try (Connection conn = Database.getConnection()) {
            String sql = "INSERT INTO events(name, date, venue, description) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, date);
            ps.setString(3, venue);
            ps.setString(4, description);
            ps.executeUpdate();
            response.sendRedirect("viewEvents");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
