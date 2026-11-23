
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.dao.DoctorDao"%>
<%@ page import="com.db.DBConnect"%>
<%@ page import="com.entity.Doctor"%>
<%@ page import="java.util.List"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>User Appointment</title>

<%@include file="component/allcss.jsp"%>

<style type="text/css">
.paint-card {
	box-shadow: 0 0 8px 0 rgba(0, 0, 0, 0.3);
	border-radius: 8px;
}

.backImg {
	background: linear-gradient(rgba(0, 0, 0, .4), rgba(0, 0, 0, .4)),
		url("img/hospital.jpg");
	height: 50vh;
	width: 100%;
	background-size: cover;
	background-position: center;
	background-repeat: no-repeat;
}

.doctor-img {
	width: 100%;
	height: 450px;
	object-fit: cover;
	border-radius: 8px;
}

.appointment-section {
	padding: 40px 0;
}

.form-control {
	padding: 10px;
}
</style>

</head>

<body>

	<%@include file="component/navbar.jsp"%>


	<div class="container-fluid backImg p-5">
		<p class="text-center fs-2 text-white fw-bold"></p>
	</div>


	<div class="container-fluid appointment-section">

		<div class="row align-items-center">


			<div class="col-lg-5 col-md-5 p-4 text-center">

				<img alt="Doctor Image" src="img/imgdoc.png"
					class="img-fluid doctor-img">

			</div>


			<div class="col-lg-7 col-md-7 px-lg-5">

				<div class="card paint-card">

					<div class="card-body p-4">

						<p class="fs-3 text-center mb-4">User Appointment</p>

						<c:if test="${not empty succMsg}">

							<div class="text-center text-success mb-3" id="logoutMsg">

								${succMsg}</div>

							<c:remove var="succMsg" scope="session" />

						</c:if>

						<c:if test="${not empty errorMsg}">

							<p class="text-center text-danger fs-5">${errorMsg}</p>

							<c:remove var="errorMsg" scope="session" />

						</c:if>

						<form class="row g-3" action="appAppointment" method="post">

							<input type="hidden" name="userId" value="${userObj.id}">


							<div class="col-md-6">
								<label class="form-label">Full Name</label> <input type="text"
									name="fullname" class="form-control"
									placeholder="Enter your name" value="${userObj.fullname}"
									required>
							</div>


							<div class="col-md-6">
								<label class="form-label">Gender</label> <select name="gender"
									class="form-control" required>
									<option value="">-- Select Gender --</option>
									<option value="Male">Male</option>
									<option value="Female">Female</option>
									<option value="Other">Other</option>
								</select>
							</div>



							<div class="col-md-6">
								<label class="form-label">Age</label> <input type="number"
									name="age" class="form-control" placeholder="Enter your age"
									min="1" max="120" required>
							</div>




							<div class="col-md-6">
								<label class="form-label">Appointment Date</label> <input
									type="date" id="appoint_date" name="appoint_date"
									class="form-control" required>
							</div>

							<script>
								const today = new Date();
								const localDate = new Date(today.getTime()
										- today.getTimezoneOffset() * 60000)
										.toISOString().split("T")[0];

								document.getElementById("appoint_date").min = localDate;
							</script>




							<div class="col-md-6">
								<label class="form-label">Email</label> <input type="email"
									name="email" class="form-control"
									placeholder="Enter your email" value="${userObj.email}"
									maxlength="100" required>
							</div>



							<div class="col-md-6">
								<label class="form-label">Phone Number</label> <input type="tel"
									name="phone" class="form-control"
									placeholder="Enter your 10-digit mobile number"
									pattern="[6-9][0-9]{9}" maxlength="10" minlength="10" required>
							</div>



							<div class="col-md-6">

								<label class="form-label"> Diseases </label>

								<textarea name="diseases" class="form-control" rows="3"
									placeholder="Enter your problem" required></textarea>

							</div>


							<div class="col-md-6">

								<label class="form-label"> Doctor </label> <select name="doctor"
									class="form-control" required>

									<option value="">-- Select Doctor --</option>

									<%
									DoctorDao dao = new DoctorDao(DBConnect.getConn());

									List<Doctor> list = dao.getAllDoctor();

									for (Doctor d : list) {
									%>

									<option value="<%=d.getId()%>">
										<%=d.getFullName()%> (<%=d.getSpecialist()%>)
									</option>

									<%
									}
									%>

								</select>

							</div>



							<div class="col-md-12">
								<label class="form-label">Full Address</label>

								<textarea name="address" class="form-control" rows="3"
									placeholder="Enter your full address" minlength="10"
									maxlength="500" pattern=".*\S.*"
									title="Please enter a valid address with at least 10 characters."
									required></textarea>
							</div>



							<c:if test="${empty userObj}">

								<div class="col-md-6 mx-auto">

									<a href="user_login.jsp" class="btn btn-success w-100">
										Login to Book Appointment </a>

								</div>

							</c:if>

							<c:if test="${not empty userObj}">

								<div class="col-md-6 mx-auto">

									<button type="submit" class="btn btn-success w-100">

										Submit</button>

								</div>

							</c:if>

						</form>

					</div>

				</div>

			</div>

		</div>

	</div>

</body>
</html>
