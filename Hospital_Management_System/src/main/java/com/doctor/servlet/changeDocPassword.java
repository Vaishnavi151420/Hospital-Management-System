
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

@WebServlet("/docchangePass")
public class changeDocPassword extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("docObj") == null) {
            resp.sendRedirect("doctor_login.jsp");
            return;
        }

        try {

            Doctor doc = (Doctor) session.getAttribute("docObj");

            int did = doc.getId();

            String oldPassword = req.getParameter("oldPassword");
            String newPassword = req.getParameter("newPassword");

            if (oldPassword == null || newPassword == null ||
                    oldPassword.trim().isEmpty() ||
                    newPassword.trim().isEmpty()) {

                session.setAttribute("errorMsg", "Please fill all fields.");

            } else {

                DoctorDao dao = new DoctorDao(DBConnect.getConn());

                if (dao.checkOldDocPassword(did, oldPassword)) {

                    if (dao.changeDocPassword(did, newPassword)) {

                        session.setAttribute("succMsg",
                                "Password changed successfully.");

                    } else {

                        session.setAttribute("errorMsg",
                                "Something went wrong on server.");
                    }

                } else {

                    session.setAttribute("errorMsg",
                            "Incorrect Old Password.");
                }
            }

        } catch (Exception e) {

            e.printStackTrace();

            session.setAttribute("errorMsg",
                    "Something went wrong. Please try again.");
        }

        resp.sendRedirect("doctor/changedocpassword.jsp");
    }
}
