
package com.admin.servlet;

import java.io.IOException;
import java.time.LocalDate;

import com.dao.DoctorDao;
import com.db.DBConnect;
import com.entity.Doctor;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/addDoctor")
public class AddDoctor extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();

		try {

			String fullname = req.getParameter("fullname");
			String dob = req.getParameter("dob");
			String qualification = req.getParameter("qualification");
			String specialist = req.getParameter("specialist");
			String email = req.getParameter("email");
			String mobno = req.getParameter("mobno");
			String password = req.getParameter("password");

		
			LocalDate birthDate = LocalDate.parse(dob);

			if (birthDate.isAfter(LocalDate.now())) {
				session.setAttribute("errorMsg", "DOB cannot be a future date.");
				resp.sendRedirect("admin/doctor.jsp");
				return;
			}

			// Email validation
			if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")) {
				session.setAttribute("errorMsg", "Please enter a valid email address.");
				resp.sendRedirect("admin/doctor.jsp");
				return;
			}

			// Mobile number validation
			if (!mobno.matches("^[0-9]{10}$")) {
				session.setAttribute("errorMsg", "Mobile number must contain exactly 10 digits.");
				resp.sendRedirect("admin/doctor.jsp");
				return;
			}

			Doctor d = new Doctor(fullname, dob, qualification, specialist, email, mobno, password);

			DoctorDao dao = new DoctorDao(DBConnect.getConn());

			if (dao.registerDoctor(d)) {

				session.setAttribute("succMsg", "Doctor Added Successfully");

			} else {

				session.setAttribute("errorMsg", "Something went wrong on server");

			}

			resp.sendRedirect("admin/doctor.jsp");

		} catch (Exception e) {

			e.printStackTrace();

			session.setAttribute("errorMsg", "Please check the entered details.");

			resp.sendRedirect("admin/doctor.jsp");
		}
	}
}
