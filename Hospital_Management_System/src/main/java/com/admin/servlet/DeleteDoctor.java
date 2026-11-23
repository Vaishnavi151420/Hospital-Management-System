
package com.admin.servlet;
import java.io.IOException;

import com.dao.DoctorDao;
import com.db.DBConnect;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/deleteDoctor")
public class DeleteDoctor extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        try {

            int id = Integer.parseInt(req.getParameter("id"));

            DoctorDao dao = new DoctorDao(DBConnect.getConn());

            boolean f = dao.deleteDoctor(id);

            if (f) {
                session.setAttribute("succMsg",
                        "Doctor deleted successfully!");
            } else {
                session.setAttribute("errorMsg",
                        "Doctor could not be deleted!");
            }

        } catch (Exception e) {

            e.printStackTrace();

            session.setAttribute("errorMsg",
                    "Something went wrong while deleting doctor!");

        }

        resp.sendRedirect(req.getContextPath() + "/admin/viewdoctor.jsp");
    }
}
