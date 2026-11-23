
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.dao.AppointmentDao"%>
<%@ page import="com.db.DBConnect"%>
<%@ page import="com.entity.Appointment"%>
<%@ page import="com.entity.User"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Appointments</title>

<%@ include file="component/allcss.jsp"%>

<style>
body {
	background-color: #f4f7f9;
}

.backImg {
	background: linear-gradient(rgba(0, 0, 0, 0.4), rgba(0, 0, 0, 0.4)),
		url("img/hospital.jpg");
	height: 50vh;
	width: 100%;
	background-size: cover;
	background-position: center;
	background-repeat: no-repeat;
	display: flex;
	align-items: center;
	justify-content: center;
}

.appointment-section {
	padding: 40px 0;
}

.appointment-card {
	background: white;
	padding: 25px;
	border-radius: 10px;
	box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
}

.page-title {
	color: #198754;
	font-weight: 600;
	margin-bottom: 25px;
}

.table thead {
	background-color: #198754;
	color: white;
}

.table th, .table td {
	vertical-align: middle;
	text-align: center;
	white-space: nowrap;
}

.table tbody tr:hover {
	background-color: #f1f8f4;
}

.book-btn {
	padding: 10px 25px;
	border-radius: 5px;
}
</style>

</head>

<body>



	<%@ include file="component/navbar.jsp"%>

	<c:if test="${empty userObj }">
	<c:redirect url="user_login.jsp"></c:redirect>
	</c:if>

	<%
	// Check whether the user is logged in
	User user = (User) session.getAttribute("userObj");

	if (user == null) {
		response.sendRedirect("user_login.jsp");
		return;
	}

	// Get the logged-in user's ID
	int userId = user.getId();

	// Fetch only this user's appointments
	AppointmentDao dao = new AppointmentDao(DBConnect.getConn());

	List<Appointment> list = dao.getAppointmentByUserId(userId);

	request.setAttribute("appointmentList", list);
	%>

	<!-- Top Background Image -->

	<div class="container-fluid backImg">
		
	</div>

	<!-- Appointment Details Section -->

	<div class="container appointment-section">

		<h3 class="text-center page-title">My Appointment Details</h3>

		<div class="appointment-card">

			<!-- No Appointments Message -->

			<c:if test="${empty appointmentList}">
				<div class="alert alert-info text-center">You have not booked
					any appointments yet.</div>
			</c:if>

			<!-- Appointment Table -->

			<c:if test="${not empty appointmentList}">

				<div class="table-responsive">

					<table class="table table-bordered table-hover">

						<thead>
							<tr>
								<th>Username</th>
								<th>Age</th>
								<th>Gender</th>
								<th>Appointment Date</th>
								<th>Disease</th>
								<th>Doctor Name</th>
								<th>Status</th>
							</tr>
						</thead>


						<tbody>

							<c:forEach var="ap" items="${appointmentList}">

								<tr>

									<td>${ap.fullName}</td>

									<td>${ap.age}</td>

									<td>${ap.gender}</td>

									<td>${ap.appointmentDate}</td>

									<td>${ap.diseases}</td>

									<td><c:choose>
											<c:when test="${not empty ap.doctorName}">
                        ${ap.doctorName}
                    </c:when>
											<c:otherwise>
                        Not Assigned
                    </c:otherwise>
										</c:choose></td>

									<td><c:choose>

											<c:when test="${ap.status eq 'Pending'}">
												<span class="badge bg-warning text-dark"> Pending </span>
											</c:when>

											<c:when test="${ap.status eq 'Approved'}">
												<span class="badge bg-success"> Approved </span>
											</c:when>

											<c:when test="${ap.status eq 'Rejected'}">
												<span class="badge bg-danger"> Rejected </span>
											</c:when>

											<c:otherwise>
												<span class="badge bg-secondary"> ${ap.status} </span>
											</c:otherwise>

										</c:choose></td>

								</tr>

							</c:forEach>

						</tbody>

					</table>

				</div>

			</c:if>

			<!-- Book New Appointment Button -->

			<div class="text-center mt-4">

				<a href="user_appointment.jsp" class="btn btn-success book-btn">

					<i class="fas fa-calendar-plus"></i> Book New Appointment

				</a>

			</div>

		</div>

	</div>

</body>
</html>
