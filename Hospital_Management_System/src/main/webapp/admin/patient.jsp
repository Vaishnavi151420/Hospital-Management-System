
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.dao.AppointmentDao"%>
<%@ page import="com.entity.Appointment"%>
<%@ page import="com.db.DBConnect"%>
<%@ page import="com.dao.DoctorDao" %>
<%@ page import="com.entity.Doctor" %>




<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>All Patient Appointments</title>

<%@ include file="../component/allcss.jsp"%>

<style>
body {
	background: #f4f7fb;
	font-family: Arial, sans-serif;
}



.paint-card {
	border: none;
	border-radius: 10px;
	box-shadow: 0 2px 12px rgba(0, 0, 0, 0.10);
}

.table thead th {
	background: #198754;
	color: white;
	white-space: nowrap;
	padding: 14px;
	font-size: 13px;
}

.table tbody td {
	padding: 12px;
	vertical-align: middle;
	font-size: 13px;
}

.table tbody tr:hover {
	background: #f1f7ff;
}




.comment-text {
	min-width: 160px;
	max-width: 250px;
	white-space: normal;
}

.empty-message {
	text-align: center;
	padding: 35px;
	color: #777;
}
</style>

</head>

<body>

	<%@ include file="navbar.jsp"%>

	<div class="container-fluid mt-4 px-4">

		<div class="mb-4">
			


		</div>

		<div class="card paint-card">

			<div class="card-header bg-white py-3">

				<h5 class="mb-0">
					<i class="fas fa-hospital-user text-success me-2"></i> Appointment
					Records
				</h5>

			</div>

			<div class="card-body">

				<div class="table-responsive">

					<table class="table table-bordered table-hover">

						<thead>

							<tr>

								<th>Patient Name</th>
								<th>Gender</th>
								<th>Age</th>
								<th>Appointment Date</th>
								<th>Email</th>
								<th>Phone</th>
								<th>Diseases</th>

								<th>Doctor Name</th>
								<th>Appointment Status</th>
								<th>Doctor Comment</th>

							</tr>

						</thead>

						<tbody>

							<%
							AppointmentDao dao = new AppointmentDao(DBConnect.getConn());
							DoctorDao dao2 = new DoctorDao(DBConnect.getConn());

							List<Appointment> list = dao.getAllAppointment();

							for(Appointment ap:list){
								Doctor d=dao2.getDoctorById(ap.getDoctorId());
								
								%>
							
							<tr>
							<th><%=ap.getFullName() %></th>
							<td><%=ap.getGender() %></td>
							<td><%=ap.getAge()%></td>
							<td><%=ap.getAppointmentDate() %></td>
							<td><%=ap.getEmail()%></td>
							<td><%=ap.getPhone() %></td>
							<td><%=ap.getDiseases() %></td>
							<td><%=d.getFullName()%></td>
							<td><%=ap.getStatus()%></td>
							<td><%=ap.getDoctorComment()%></td>
							<td></td>
							
							</tr>
						
							<% 
								
							}
							%>

							
						</tbody>

					</table>

				</div>

			</div>

		</div>

	</div>

</body>
</html>
