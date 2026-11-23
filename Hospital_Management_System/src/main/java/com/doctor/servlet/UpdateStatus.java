
package com.doctor.servlet;

import java.io.IOException;

import com.dao.AppointmentDao;
import com.db.DBConnect;
import com.entity.Doctor;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateStatus")
public class UpdateStatus extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            int did = Integer.parseInt(request.getParameter("did"));
            String comm = request.getParameter("comm");

            AppointmentDao dao = new AppointmentDao(DBConnect.getConn());

            HttpSession session = request.getSession();

            if (dao.updateCommentStatus(id, did, comm)) {
                session.setAttribute("succMsg", "Comment Updated");
                response.sendRedirect("doctor/view_patients.jsp");
            } else {
                session.setAttribute("errorMsg", "Something Wrong on the server");
                response.sendRedirect("doctor/view_patients.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
