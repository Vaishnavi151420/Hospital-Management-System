
package com.user.servlet;

import java.io.IOException;

import com.dao.AppointmentDao;
import com.db.DBConnect;
import com.entity.Appointment;
import com.entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/appAppointment")
public class AppointmentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        User user = null;

        if (session != null) {
            user = (User) session.getAttribute("userObj");
        }

        if (user == null) {
            resp.sendRedirect("user_login.jsp");
            return;
        }

        try {

            Appointment ap = new Appointment();

            // Get user ID directly from logged-in session
            ap.setUserId(user.getId());

            ap.setFullName(req.getParameter("fullname"));
            ap.setGender(req.getParameter("gender"));
            ap.setAge(req.getParameter("age"));
            ap.setAppointmentDate(req.getParameter("appoint_date"));
            ap.setEmail(req.getParameter("email"));
            ap.setPhone(req.getParameter("phone"));
            ap.setDiseases(req.getParameter("diseases"));
            ap.setDoctorId(Integer.parseInt(req.getParameter("doctor")));
            ap.setAddress(req.getParameter("address"));

            ap.setStatus("Pending");

            AppointmentDao dao =
                new AppointmentDao(DBConnect.getConn());

            boolean f = dao.addAppointment(ap);

            if (f) {
                session.setAttribute("succMsg",
                    "Appointment Booked Successfully!");
            } else {
                session.setAttribute("errorMsg",
                    "Something went wrong!");
            }

            resp.sendRedirect("user_appointment.jsp");

        } catch (Exception e) {

            e.printStackTrace();

            if (session != null) {
                session.setAttribute("errorMsg",
                    "Unable to book appointment!");
            }

            resp.sendRedirect("user_appointment.jsp");
        }
    }
}
