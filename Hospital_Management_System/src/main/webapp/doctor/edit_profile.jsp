
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>

<%@ page import="com.entity.Doctor"%>
<%@ page import="java.util.List"%>
<%@ page import="com.dao.SpecialistDao"%>
<%@ page import="com.entity.Specialist"%>

<%@ page import="com.db.DBConnect"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Doctor Profile</title>

<%@ include file="../component/allcss.jsp"%>

<style>
body {
	background-color: #f4f7fb;
}

.profile-card {
	border: none;
	border-radius: 10px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.15);
}

.profile-title {
	color: #198754;
	font-weight: 600;
}

.form-control {
	padding: 10px;
	border-radius: 6px;
}

.btn-update {
	background-color: #198754;
	color: white;
	padding: 9px 25px;
	border: none;
	border-radius: 6px;
}

.btn-update:hover {
	background-color: #146c43;
	color: white;
}
</style>

</head>

<body>

	<c:if test="${empty docObj}">
		<c:redirect url="../doctor_login.jsp" />
	</c:if>

	<%@ include file="navbar.jsp"%>

	<%
	Doctor d = (Doctor) session.getAttribute("docObj");
	%>

	<%
	SpecialistDao sdao = new SpecialistDao(DBConnect.getConn());
	List<Specialist> specialists = sdao.getAllSpecialist();
	%>



	<div class="container p-5">

		<div class="row justify-content-center">

			<div class="col-md-8 col-lg-6">

				<div class="card profile-card">

					<div class="card-body p-4">

						<h3 class="text-center profile-title mb-4">Edit Doctor
							Profile</h3>

						<c:if test="${not empty succMsg}">
							<div class="text-center text-success mb-3">${succMsg}</div>
							<c:remove var="succMsg" scope="session" />
						</c:if>

						<c:if test="${not empty errorMsg}">
							<div class="text-center text-danger mb-3">${errorMsg}</div>
							<c:remove var="errorMsg" scope="session" />
						</c:if>

						<form action="../updateDoctorProfile" method="post">

							<input type="hidden" name="id" value="<%=d.getId()%>">

							<div class="mb-3">
								<label class="form-label">Full Name</label> <input type="text"
									name="fullName" class="form-control"
									value="<%=d.getFullName()%>" required>
							</div>

							<div class="mb-3">
								<label class="form-label">Date of Birth</label> <input
									type="date" name="dob" class="form-control"
									value="<%=d.getDob()%>" required>
							</div>

							<div class="mb-3">
								<label class="form-label">Qualification</label> <input
									type="text" name="qualification" class="form-control"
									value="<%=d.getQualification()%>" required>
							</div>

							<div class="mb-3">
								<label class="form-label">Specialist</label> <select
									name="specialist" class="form-control" required>
									<option value="">Select Specialist</option>

									<%
									for (Specialist s : specialists) {
									%>

									<option value="<%=s.getId()%>"
										<%=String.valueOf(s.getId()).equals(String.valueOf(d.getSpecialist())) ? "selected" : ""%>>
										<%=s.getSpecialistName()%>
									</option>

									<%
									}
									%>
								</select>
							</div>

							<div class="mb-3">
								<label class="form-label">Email</label> <input type="email"
									name="email" class="form-control" value="<%=d.getEmail()%>"
									required>
							</div>

							<div class="mb-3">
								<label class="form-label">Mobile Number</label> <input
									type="text" name="mobNo" class="form-control"
									value="<%=d.getMobno()%>" required>
							</div>

							<div class="text-center mt-4">
								<button type="submit" class="btn btn-update">
									<i class="fas fa-save me-2"></i> Update Profile
								</button>
							</div>

						</form>

					</div>

				</div>

			</div>

		</div>

	</div>

</body>
</html>
