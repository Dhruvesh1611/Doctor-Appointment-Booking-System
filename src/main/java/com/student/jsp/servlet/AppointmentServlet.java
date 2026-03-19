package com.student.jsp.servlet;

import com.student.jsp.model.Appointment;
import com.student.jsp.model.Doctor;
import com.student.jsp.util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/appointment")
public class AppointmentServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("bookForm".equals(action)) {
            // show booking form for doctor
            int doctorId = Integer.parseInt(req.getParameter("doctorId"));
            String sql = "SELECT id, name, specialization FROM doctors WHERE id = ?";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, doctorId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        Doctor d = new Doctor(rs.getInt("id"), rs.getString("name"), rs.getString("specialization"));
                        req.setAttribute("doctor", d);
                        req.getRequestDispatcher("/book.jsp").forward(req, resp);
                        return;
                    }
                }
            } catch (SQLException e) { e.printStackTrace(); }
        } else if ("my".equals(action)) {
            HttpSession session = req.getSession(false);
            if (session == null || session.getAttribute("patientId") == null) {
                resp.sendRedirect(req.getContextPath() + "/login.jsp");
                return;
            }
            int patientId = (int) session.getAttribute("patientId");
            List<Appointment> list = new ArrayList<>();
            String sql = "SELECT id, patient_id, doctor_id, date, time FROM appointments WHERE patient_id = ? ORDER BY date";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, patientId);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        Appointment a = new Appointment();
                        a.setId(rs.getInt("id"));
                        a.setPatientId(rs.getInt("patient_id"));
                        a.setDoctorId(rs.getInt("doctor_id"));
                        a.setDate(LocalDate.parse(rs.getString("date")));
                        a.setTime(LocalTime.parse(rs.getString("time")));
                        list.add(a);
                    }
                }
            } catch (SQLException e) { e.printStackTrace(); }
            req.setAttribute("appointments", list);
            req.getRequestDispatcher("/myAppointments.jsp").forward(req, resp);
            return;
        }
        resp.sendRedirect(req.getContextPath() + "/doctors");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("book".equals(action)) {
            HttpSession session = req.getSession(false);
            if (session == null || session.getAttribute("patientId") == null) {
                resp.sendRedirect(req.getContextPath() + "/login.jsp");
                return;
            }
            int patientId = (int) session.getAttribute("patientId");
            int doctorId = Integer.parseInt(req.getParameter("doctorId"));
            String date = req.getParameter("date");
            String time = req.getParameter("time");
            String sql = "INSERT INTO appointments (patient_id, doctor_id, date, time) VALUES (?, ?, ?, ?)";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, patientId);
                ps.setInt(2, doctorId);
                ps.setString(3, date);
                ps.setString(4, time);
                ps.executeUpdate();
            } catch (SQLException e) { e.printStackTrace(); }
            resp.sendRedirect(req.getContextPath() + "/appointment?action=my");
        } else {
            resp.sendRedirect(req.getContextPath() + "/doctors");
        }
    }
}
