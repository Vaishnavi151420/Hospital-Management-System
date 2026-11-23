
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.entity.Doctor;

public class DoctorDao {

	private Connection conn;

	public DoctorDao(Connection conn) {
		super();
		this.conn = conn;
	}

	public boolean registerDoctor(Doctor d) {

		boolean f = false;

		try {

			String sql = "insert into doctor(full_name,dob,qualification,specialist,email,mobno,password) values(?,?,?,?,?,?,?)";

			PreparedStatement ps = conn.prepareStatement(sql);

			ps.setString(1, d.getFullName());
			ps.setString(2, d.getDob());
			ps.setString(3, d.getQualification());
			ps.setString(4, d.getSpecialist());
			ps.setString(5, d.getEmail());
			ps.setString(6, d.getMobno());
			ps.setString(7, d.getPassword());

			int i = ps.executeUpdate();

			if (i == 1) {
				f = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return f;
	}

	public List<Doctor> getAllDoctor() {

		List<Doctor> list = new ArrayList<Doctor>();

		try {
			String sql = "SELECT d.*, s.spec_name " + "FROM doctor d "
					+ "LEFT JOIN specialist s ON d.specialist = s.id " + "ORDER BY d.id DESC";

			PreparedStatement ps = conn.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Doctor d = new Doctor();

				d.setId(rs.getInt("id"));
				d.setFullName(rs.getString("full_name"));
				d.setDob(rs.getString("dob"));
				d.setQualification(rs.getString("qualification"));

				d.setSpecialist(rs.getString("spec_name"));

				d.setEmail(rs.getString("email"));
				d.setMobno(rs.getString("mobno"));
				d.setPassword(rs.getString("password"));

				list.add(d);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	public Doctor getDoctorById(int id) {

		Doctor d = null;

		try {

			String sql = "SELECT d.*, s.spec_name " + "FROM doctor d " + "LEFT JOIN specialist s "
					+ "ON d.specialist = s.id " + "WHERE d.id = ?";

			PreparedStatement ps = conn.prepareStatement(sql);

			ps.setInt(1, id);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				d = new Doctor();

				d.setId(rs.getInt("id"));

				d.setFullName(rs.getString("full_name"));

				d.setDob(rs.getString("dob"));

				d.setQualification(rs.getString("qualification"));

				d.setSpecialist(String.valueOf(rs.getInt("specialist")));

				d.setEmail(rs.getString("email"));

				d.setMobno(rs.getString("mobno"));

				d.setPassword(rs.getString("password"));

			}

		} catch (Exception e) {

			e.printStackTrace();

		}

		return d;

	}

	public boolean updateDoctor(Doctor d) {

		boolean f = false;

		try {

			String sql;

			if (d.getPassword() == null || d.getPassword().trim().isEmpty()) {

				sql = "UPDATE doctor SET full_name=?, dob=?, qualification=?, "
						+ "specialist=?, email=?, mobno=? WHERE id=?";

				PreparedStatement ps = conn.prepareStatement(sql);

				ps.setString(1, d.getFullName());
				ps.setString(2, d.getDob());
				ps.setString(3, d.getQualification());
				ps.setString(4, d.getSpecialist());
				ps.setString(5, d.getEmail());
				ps.setString(6, d.getMobno());
				ps.setInt(7, d.getId());

				f = ps.executeUpdate() > 0;

			} else {

				sql = "UPDATE doctor SET full_name=?, dob=?, qualification=?, "
						+ "specialist=?, email=?, mobno=?, password=? WHERE id=?";

				PreparedStatement ps = conn.prepareStatement(sql);

				ps.setString(1, d.getFullName());
				ps.setString(2, d.getDob());
				ps.setString(3, d.getQualification());
				ps.setString(4, d.getSpecialist());
				ps.setString(5, d.getEmail());
				ps.setString(6, d.getMobno());
				ps.setString(7, d.getPassword());
				ps.setInt(8, d.getId());

				f = ps.executeUpdate() > 0;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return f;

	}

	public boolean deleteDoctor(int id) {

		boolean f = false;

		try {

			String sql = "DELETE FROM doctor WHERE id=?";

			PreparedStatement ps = conn.prepareStatement(sql);

			ps.setInt(1, id);

			int i = ps.executeUpdate();

			if (i == 1) {
				f = true;
			}

		} catch (Exception e) {

			e.printStackTrace();

		}

		return f;
	}

	public Doctor login(String email, String psw) {
		Doctor d = null;
		try {

			String sql = "Select * from doctor where email=? and password=?";

			PreparedStatement ps = conn.prepareStatement(sql);

			ps.setString(1, email);
			ps.setString(2, psw);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				d = new Doctor();
				d.setId(rs.getInt(1));
				d.setFullName(rs.getString(2));
				d.setDob(rs.getString(3));
				d.setQualification(rs.getString(4));
				d.setSpecialist(rs.getString(5));
				d.setEmail(rs.getString(6));
				d.setMobno(rs.getString(7));
				d.setPassword(rs.getString(8));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return d;
	}

	public int countDoctor() {
		int i = 0;

		try {
			String sql = "Select * from doctor";
			PreparedStatement ps = conn.prepareStatement(sql);

			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				i++;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return i;
	}

	public int countAppointment() {
		int i = 0;

		try {
			String sql = "Select * from appointment";
			PreparedStatement ps = conn.prepareStatement(sql);

			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				i++;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return i;
	}

	public int countUser() {
		int i = 0;

		try {
			String sql = "Select * from user_details";
			PreparedStatement ps = conn.prepareStatement(sql);

			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				i++;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return i;
	}

	public int countSpecialist() {
		int i = 0;

		try {
			String sql = "Select * from specialist";
			PreparedStatement ps = conn.prepareStatement(sql);

			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				i++;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return i;
	}

	public int countAppoinmentByDoctorID(int did) {
		int i = 0;

		try {
			String sql = "Select * from appointment where doctorId=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, did);
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				i++;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return i;
	}

	public boolean updateDoctorProfile(int id, String fullName, String dob, String qualification, String specialist,
			String email, String mobNo) {

		boolean f = false;

		try {
			String sql = "UPDATE doctor SET full_name=?, dob=?, qualification=?, "
					+ "specialist=?, email=?, mobno=? WHERE id=?";

			PreparedStatement ps = conn.prepareStatement(sql);

			ps.setString(1, fullName);
			ps.setString(2, dob);
			ps.setString(3, qualification);
			ps.setString(4, specialist);
			ps.setString(5, email);
			ps.setString(6, mobNo);
			ps.setInt(7, id);

			int i = ps.executeUpdate();

			if (i > 0) {
				f = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return f;
	}

	public boolean checkOldDocPassword(int docid, String oldPassword) {

		boolean f = false;
		try {
			String sql = "Select * from  doctor where id =? and password=?";

			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, docid);
			ps.setString(2, oldPassword);

			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				f = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return f;
	}

	public boolean changeDocPassword(int docid, String newPassword) {

		boolean f = false;

		try {
			String sql = "UPDATE doctor SET password=? WHERE id=? ";

			PreparedStatement ps = conn.prepareStatement(sql);

			ps.setString(1, newPassword);
			ps.setInt(2, docid);

			int i = ps.executeUpdate();

			if (i == 1) {
				f = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return f;
	}

}
