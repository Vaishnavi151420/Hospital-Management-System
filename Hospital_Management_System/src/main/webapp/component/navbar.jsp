
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>

<nav class="navbar navbar-expand-lg navbar-dark bg-success">
	<div class="container-fluid">
		<a class="navbar-brand fs-4" href="index.jsp"><i
			class="fas fa-clinic-medical"></i>Medi Home</a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			data-bs-target="#navbarSupportedContent"
			aria-controls="navbarSupportedContent" aria-expanded="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse" id="navbarSupportedContent">
			<ul class="navbar-nav mb-lg-0 ms-auto fs-5">

				<c:if test="${empty userObj }">
                     
					<li class="nav-item ">
					
					<a class="nav-link active"
						aria-current="page" href="admin/index.jsp">Admin</a></li>
					<li class="nav-item"><a class="nav-link active"
						aria-current="page" href="doctor_login.jsp">Doctor</a></li>
					<li class="nav-item"><a class="nav-link active"
						aria-current="page" href="user_appointment.jsp">Appointment</a></li>
					<li class="nav-item"><a class="nav-link active"
						aria-current="page" href="user_login.jsp">User</a></li>
				</c:if>


				<c:if test="${not empty userObj }">
					<li class="nav-item "><a class="nav-link active"
						aria-current="page" href="user_appointment.jsp">APPOINTMENT</a></li>
					<li class="nav-item"><a class="nav-link active"
						aria-current="page" href="view_appointment.jsp">VIEW
							APPOINTMENT</a></li>

					<li class="nav-item dropdown "><a
						class="nav-link dropdown-toggle active" href="#"
						id="navbarDropdown" role="button" data-bs-toggle="dropdown"
						aria-expanded="false"> ${userObj.fullname} </a>
						<ul class="dropdown-menu dropdown-menu-end"
							aria-labelledby="doctorDropdown">

							<li><a class="dropdown-item" href="changepassword.jsp">Change
									Password</a></li>
									 <hr class="dropdown-divider">
							<li><a class="dropdown-item text-danger " href="userlogout">Logout</a></li>
						</ul></li>

				</c:if>



			</ul>

		</div>
	</div>
</nav>