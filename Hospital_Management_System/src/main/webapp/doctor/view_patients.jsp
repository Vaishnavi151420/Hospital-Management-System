
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.dao.AppointmentDao"%>
<%@ page import="com.entity.Appointment"%>
<%@ page import="com.entity.Doctor"%>
<%@ page import="com.db.DBConnect"%>

<%@ page isELIgnored="false"%>

<%
Doctor doc = (Doctor) session.getAttribute("docObj");

if (doc == null) {
	response.sendRedirect("../doctor.login.jsp");
	return;
}

AppointmentDao dao = new AppointmentDao(DBConnect.getConn());

List<Appointment> appointmentList = dao.getAppointmentByDoctorId(doc.getId());
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Patient Requests</title>

<%@ include file="../component/allcss.jsp"%>

<style>
body {
	background: #f4f7fb;
	font-family: Arial, sans-serif;
}

.page-title {
	color: #343a40;
	font-weight: 600;
}

.subtitle {
	color: #777;
	margin-bottom: 25px;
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
	font-size: 14px;
	padding: 14px;
}

.table tbody td {
	padding: 13px;
	vertical-align: middle;
	font-size: 14px;
}

.table tbody tr:hover {
	background: #f1f7ff;
}

.badge-pending {
	background: #fff3cd;
	color: #856404;
	padding: 7px 12px;
}

.badge-approved {
	background: #d4edda;
	color: #155724;
	padding: 7px 12px;
}

.badge-rejected {
	background: #f8d7da;
	color: #721c24;
	padding: 7px 12px;
}

.patient-name {
	font-weight: 600;
	color: #333;
}

.empty-message {
	padding: 35px;
	color: #777;
	text-align: center;
}

.badge-completed {
	background: #cfe2ff;
	color: #084298;
	padding: 7px 12px;
}
</style>
</head>

<body>

	<%@ include file="navbar.jsp"%>

	<div class="container-fluid mt-4 px-4">

		<%
		if ("1".equals(request.getParameter("success"))) {
		%>
		<div class="alert alert-success alert-dismissible fade show">
			Doctor's comment submitted successfully! Appointment status updated
			to Completed.

			<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		</div>
		<%
		}

		if ("1".equals(request.getParameter("error"))) {
		%>
		<div class="alert alert-danger alert-dismissible fade show">
			Unable to submit the comment. Please try again.

			<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		</div>
		<%
		}
		%>

		<div class="mb-4"></div>

		<div class="card paint-card">

			<div class="card-header bg-white py-3">
				<h5 class="mb-0">
					<i class="fas fa-hospital-user text-success me-2"></i> Patient
					Requests
				</h5>
			</div>

			<div class="card-body">

				<div class="table-responsive">

					<table class="table table-bordered table-hover">

						<thead>
							<tr>
								<th>Appointment ID</th>
								<th>Patient Name</th>
								<th>Gender</th>
								<th>Age</th>
								<th>Appointment Date</th>

								<th>Phone</th>
								<th>Health Problem</th>
								<th>Status</th>
								<th>Comment</th>
							</tr>
						</thead>

						<tbody>

							<%
							if (appointmentList != null && !appointmentList.isEmpty()) {

								for (Appointment a : appointmentList) {

									String status = a.getStatus();
									String badge = "badge-pending";

									if ("Approved".equalsIgnoreCase(status)) {
								badge = "badge-approved";
									} else if ("Rejected".equalsIgnoreCase(status)) {
								badge = "badge-rejected";
									} else if ("Completed".equalsIgnoreCase(status)) {
								badge = "badge-completed";
									}
							%>

							<tr>

								<td><%=a.getId()%></td>

								<td class="patient-name"><%=a.getFullName()%></td>

								<td><%=a.getGender()%></td>

								<td><%=a.getAge()%></td>

								<td><%=a.getAppointmentDate()%></td>



								<td><%=a.getPhone()%></td>

								<td><%=a.getDiseases()%></td>

								<td>
									<%
									if ("Completed".equalsIgnoreCase(status) && a.getDoctorComment() != null && !a.getDoctorComment().trim().isEmpty()) {
									%> <span
									class="text-success"> <%=a.getDoctorComment()%>
								</span> <%
 } else {
 %> <span class="badge <%=badge%>"> <%=status%>
								</span> <%
 }
 %>
								</td>



								<td>
									<%
									if ("Completed".equalsIgnoreCase(status)) {
									%>

									<button type="button" class="btn btn-sm btn-success" disabled>
										Comment</button> <%
 } else {
 %> <a href="patient_comment.jsp?id=<%=a.getId()%>"
									class="btn btn-sm btn-success"> Comment </a> <%
 }
 %>
								</td>

							</tr>

							<%
							}

							} else {
							%>

							<tr>
								<td colspan="10" class="empty-message"><i
									class="fas fa-calendar-times fa-2x mb-3"></i> <br> No
									patient appointment requests found.</td>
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
