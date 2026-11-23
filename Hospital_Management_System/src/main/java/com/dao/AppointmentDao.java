
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.entity.Appointment;

public class AppointmentDao {

	private Connection conn;

	public AppointmentDao(Connection conn) {
		super();
		this.conn = conn;
	}

	// Add Appointment
	public boolean addAppointment(Appointment ap) {

		boolean f = false;

		try {

			String sql = "INSERT INTO appointment " + "(userId, fullName, gender, age, appointmentDate, "
					+ "email, phone, diseases, doctorId, address, status) "
					+ "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

			PreparedStatement ps = conn.prepareStatement(sql);

			ps.setInt(1, ap.getUserId());
			ps.setString(2, ap.getFullName());
			ps.setString(3, ap.getGender());
			ps.setString(4, ap.getAge());
			ps.setDate(5, java.sql.Date.valueOf(ap.getAppointmentDate()));
			ps.setString(6, ap.getEmail());
			ps.setString(7, ap.getPhone());
			ps.setString(8, ap.getDiseases());
			ps.setInt(9, ap.getDoctorId());
			ps.setString(10, ap.getAddress());
			ps.setString(11, ap.getStatus());

			int i = ps.executeUpdate();

			if (i == 1) {
				f = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return f;
	}

	public List<Appointment> getAppointmentByUserId(int userId) {

		List<Appointment> list = new ArrayList<>();

		String sql = "SELECT a.*, d.full_name AS doctorName " + "FROM appointment a "
				+ "LEFT JOIN doctor d ON a.doctorId = d.id " + "WHERE a.userId = ? " + "ORDER BY a.id DESC";

		try {
			PreparedStatement ps = conn.prepareStatement(sql);

			ps.setInt(1, userId);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Appointment ap = new Appointment();

				ap.setId(rs.getInt("id"));
				ap.setUserId(rs.getInt("userId"));
				ap.setFullName(rs.getString("fullName"));
				ap.setAge(rs.getString("age"));
				ap.setGender(rs.getString("gender"));
				ap.setAppointmentDate(rs.getString("appointmentDate"));
				ap.setDiseases(rs.getString("diseases"));

				// Doctor ID from appointment table
				ap.setDoctorId(rs.getInt("doctorId"));

				// Doctor name from doctor table
				ap.setDoctorName(rs.getString("doctorName"));

				ap.setStatus(rs.getString("status"));

				list.add(ap);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	public List<Appointment> getAppointmentByDoctorId(int doctorId) {

		List<Appointment> list = new ArrayList<>();

		String sql = "SELECT * FROM appointment WHERE doctorId=? ORDER BY id DESC";

		try {
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, doctorId);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Appointment a = new Appointment();

				a.setId(rs.getInt("id"));
				a.setUserId(rs.getInt("userId"));
				a.setFullName(rs.getString("fullName"));
				a.setGender(rs.getString("gender"));
				a.setAge(rs.getString("age"));
				a.setAppointmentDate(rs.getString("appointmentDate"));
				a.setEmail(rs.getString("email"));
				a.setPhone(rs.getString("phone"));
				a.setDiseases(rs.getString("diseases"));
				a.setDoctorId(rs.getInt("doctorId"));
				a.setStatus(rs.getString("status"));
				a.setDoctorComment(rs.getString("doctorComment"));
				list.add(a);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	public Appointment getAppointmentById(int id) {

		Appointment a = null;

		try {
			String sql = "SELECT * FROM appointment WHERE id=?";

			PreparedStatement ps = conn.prepareStatement(sql);

			ps.setInt(1, id);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				a = new Appointment();

				a.setId(rs.getInt("id"));
				a.setUserId(rs.getInt("userId"));
				a.setFullName(rs.getString("fullName"));
				a.setGender(rs.getString("gender"));
				a.setAge(rs.getString("age"));
				a.setAppointmentDate(rs.getString("appointmentDate"));
				a.setEmail(rs.getString("email"));
				a.setPhone(rs.getString("phone"));
				a.setDiseases(rs.getString("diseases"));
				a.setDoctorId(rs.getInt("doctorId"));
				a.setStatus(rs.getString("status"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return a;
	}

	public boolean updateCommentStatus(int id, int doctId, String comm) {

		boolean f = false;

		try {

			String sql = "UPDATE appointment " + "SET doctorComment=?, status=? " + "WHERE id=? AND doctorId=?";

			PreparedStatement ps = conn.prepareStatement(sql);

			ps.setString(1, comm);
			ps.setString(2, "Completed");
			ps.setInt(3, id);
			ps.setInt(4, doctId);

			int i = ps.executeUpdate();

			if (i == 1) {
				f = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return f;
	}

	public List<Appointment> getAllAppointment() {

		List<Appointment> list = new ArrayList<>();

		String sql = "select * from appointment order by id desc";

		try {
			PreparedStatement ps = conn.prepareStatement(sql);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Appointment a = new Appointment();

				a.setId(rs.getInt("id"));
				a.setUserId(rs.getInt("userId"));
				a.setFullName(rs.getString("fullName"));
				a.setGender(rs.getString("gender"));
				a.setAge(rs.getString("age"));
				a.setAppointmentDate(rs.getString("appointmentDate"));
				a.setEmail(rs.getString("email"));
				a.setPhone(rs.getString("phone"));
				a.setDiseases(rs.getString("diseases"));
				a.setDoctorId(rs.getInt("doctorId"));
				a.setAddress(rs.getString("address"));
				a.setStatus(rs.getString("status"));
				a.setDoctorComment(rs.getString("doctorComment"));

				

				list.add(a);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}
}
