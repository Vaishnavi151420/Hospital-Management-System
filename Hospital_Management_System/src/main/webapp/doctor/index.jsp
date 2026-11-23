
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.db.DBConnect"%>
<%@ page import="com.dao.DoctorDao"%>
<%@ page import="com.entity.Doctor"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<%
Doctor d = (Doctor) session.getAttribute("docObj");

if (d == null) {
	response.sendRedirect("../doctor_login.jsp");
	return;
}

DoctorDao dao = new DoctorDao(DBConnect.getConn());
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Doctor Dashboard</title>

<%@ include file="../component/allcss.jsp"%>

<style type="text/css">
body {
	background-color: #f4f7fb;
	font-family: Arial, sans-serif;
}

.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
	border: none;
	border-radius: 10px;
}

.dashboard-title {
	font-weight: 600;
	color: #343a40;
}

.dashboard-subtitle {
	color: #777;
	margin-bottom: 35px;
}

.card-body {
	padding: 30px 20px;
}

.card-body i {
	margin-bottom: 12px;
}

.card-body p {
	margin-top: 10px;
	margin-bottom: 15px;
}
</style>

</head>

<body>

	<c:if test="${empty docObj }">
		<c:redirect url="../doctor_login.jsp"></c:redirect>
	</c:if>



	<%@ include file="navbar.jsp"%>

	<div class="container p-5">



		<div class="text-center mb-4">

			<p class="fs-3 dashboard-title">Doctor Dashboard</p>

			<p class="dashboard-subtitle">
				Welcome,
				<%=d.getFullName()%>. Manage doctors and patients easily.
			</p>

		</div>




		<div class="row justify-content-center g-4">



			<div class="col-lg-4 col-md-5 col-sm-8">

				<div class="card paint-card">

					<div class="card-body text-center text-success">

						<i class="fas fa-user-md fa-3x"></i>

						<p class="fs-4 text-center">
							Total Doctors <br>
							<%=dao.countDoctor()%>
						</p>

					</div>

				</div>

			</div>




			<div class="col-lg-4 col-md-5 col-sm-8">

				<div class="card paint-card">

					<div class="card-body text-center text-success">

						<i class="fas fa-calendar-check fa-3x"></i>

						<p class="fs-4 text-center">
							Total Appointments <br>
							<%=dao.countAppoinmentByDoctorID(d.getId())%>
						</p>

					</div>

				</div>

			</div>

		</div>

	</div>

</body>
</html>
