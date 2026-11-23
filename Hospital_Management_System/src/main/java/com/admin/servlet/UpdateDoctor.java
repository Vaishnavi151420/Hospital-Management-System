package com.admin.servlet;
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

@WebServlet("/updateDoctor")
public class UpdateDoctor extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(req.getParameter("id"));

            String fullname = req.getParameter("fullname");
            String dob = req.getParameter("dob");
            String qualification = req.getParameter("qualification");
            String specialist = req.getParameter("specialist");
            String email = req.getParameter("email");
            String mobno = req.getParameter("mobno");
            String password = req.getParameter("password");

            Doctor d = new Doctor();

            d.setId(id);
            d.setFullName(fullname);
            d.setDob(dob);
            d.setQualification(qualification);
            d.setSpecialist(specialist);
            d.setEmail(email);
            d.setMobno(mobno);
            d.setPassword(password);

            DoctorDao dao = new DoctorDao(DBConnect.getConn());

            HttpSession session = req.getSession();

            boolean f = dao.updateDoctor(d);

            if (f) {
                session.setAttribute("succMsg",
                        "Doctor details updated successfully!");
            } else {
                session.setAttribute("errorMsg",
                        "Something went wrong! Unable to update doctor.");
            }

            resp.sendRedirect("admin/viewdoctor.jsp");

        } catch (Exception e) {

            e.printStackTrace();

            req.getSession().setAttribute("errorMsg",
                    "Invalid doctor details or update failed.");

            resp.sendRedirect("admin/viewdoctor.jsp");
        }
    }
}
