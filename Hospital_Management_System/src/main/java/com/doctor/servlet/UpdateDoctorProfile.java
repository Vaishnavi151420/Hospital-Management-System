
package com.doctor.servlet;

import java.io.IOException;

import com.dao.DoctorDao;
import com.db.DBConnect;
import com.entity.Doctor;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateDoctorProfile")
public class UpdateDoctorProfile extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        String redirect = req.getContextPath() + "/doctor/edit_profile.jsp";

        if (session == null || session.getAttribute("docObj") == null) {
            resp.sendRedirect(req.getContextPath() + "/doctor_login.jsp");
            return;
        }

        try {
            Doctor d = (Doctor) session.getAttribute("docObj");

            // Get ID from the logged-in doctor's session
            int id = d.getId();

            String fullName = req.getParameter("fullName");
            String dob = req.getParameter("dob");
            String qualification = req.getParameter("qualification");
            String specialist = req.getParameter("specialist");
            String email = req.getParameter("email");
            String mobNo = req.getParameter("mobNo");

            if (fullName == null || fullName.trim().isEmpty()
                    || dob == null || dob.trim().isEmpty()
                    || qualification == null || qualification.trim().isEmpty()
                    || specialist == null || specialist.trim().isEmpty()
                    || email == null || email.trim().isEmpty()
                    || mobNo == null || mobNo.trim().isEmpty()) {

                session.setAttribute("errorMsg", "Please fill all fields.");

            } else {

                DoctorDao dao = new DoctorDao(DBConnect.getConn());

                boolean f = dao.updateDoctorProfile(
                        id, fullName, dob, qualification,
                        specialist, email, mobNo
                );

                if (f) {
                    // Fetch updated doctor details
                    Doctor updatedDoctor = dao.getDoctorById(id);

                    if (updatedDoctor != null) {
                        session.setAttribute("docObj", updatedDoctor);
                    }

                    session.setAttribute("succMsg",
                            "Profile updated successfully.");

                } else {
                    session.setAttribute("errorMsg",
                            "Unable to update profile.");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();

            session.setAttribute("errorMsg",
                    "Something went wrong. Please try again.");
        }

        resp.sendRedirect(redirect);
    }
}
