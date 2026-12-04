package com.mycompany.nicoleprofile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "NewServlet", urlPatterns = {"/NewServlet"})
public class NewServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        if (action == null || "add".equals(action)) {
            addProfile(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Unknown action.");
        }
    }

    private void addProfile(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ProfileBean profile = new ProfileBean(
                request.getParameter("studentID"),
                request.getParameter("name"),
                request.getParameter("programme"),
                request.getParameter("email"),
                request.getParameter("hobbies"),
                request.getParameter("introduction")
        );

        String sql = "INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, profile.getStudentID());
            stmt.setString(2, profile.getName());
            stmt.setString(3, profile.getProgramme());
            stmt.setString(4, profile.getEmail());
            stmt.setString(5, profile.getHobbies());
            stmt.setString(6, profile.getIntroduction());
            stmt.executeUpdate();
            request.setAttribute("profile", profile);
            request.getRequestDispatcher("/profile.jsp").forward(request, response);
        } catch (SQLException ex) {
            log("Unable to save profile", ex);
            request.setAttribute("errorMessage", ex.getErrorCode() == 1062
                    ? "This Student ID already exists. Please use a different Student ID."
                    : "The profile could not be saved. Check your database connection and try again.");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        if ("search".equals(action)) {
            searchProfiles(request, response);
        } else {
            viewProfiles(request, response);
        }
    }

    private void viewProfiles(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<ProfileBean> profiles = new ArrayList<ProfileBean>();
        String sql = "SELECT studentID, name, programme, email, hobbies, introduction FROM Profile ORDER BY name";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                profiles.add(readProfile(rs));
            }
            request.setAttribute("profiles", profiles);
            request.getRequestDispatcher("/viewProfiles.jsp").forward(request, response);
        } catch (SQLException ex) {
            log("Unable to retrieve profiles", ex);
            request.setAttribute("errorMessage", "Profiles could not be retrieved. Check your database connection.");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private void searchProfiles(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        if (keyword == null) keyword = "";
        List<ProfileBean> profiles = new ArrayList<ProfileBean>();
        String sql = "SELECT studentID, name, programme, email, hobbies, introduction FROM Profile "
                   + "WHERE studentID LIKE ? OR name LIKE ? ORDER BY name";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, "%" + keyword.trim() + "%");
            stmt.setString(2, "%" + keyword.trim() + "%");
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) profiles.add(readProfile(rs));
            }
            request.setAttribute("profiles", profiles);
            request.setAttribute("keyword", keyword);
            request.getRequestDispatcher("/searchProfile.jsp").forward(request, response);
        } catch (SQLException ex) {
            log("Unable to search profiles", ex);
            request.setAttribute("errorMessage", "The search could not be completed. Check your database connection.");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private ProfileBean readProfile(ResultSet rs) throws SQLException {
        return new ProfileBean(rs.getString("studentID"), rs.getString("name"),
                rs.getString("programme"), rs.getString("email"),
                rs.getString("hobbies"), rs.getString("introduction"));
    }
}
