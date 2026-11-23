
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
	<div class="container-fluid">

		<a class="navbar-brand" href="index.jsp"><i
			class="fas fa-clinic-medical"></i>Medi Home</a>

		<button class="navbar-toggler" type="button"
			data-bs-toggler="collapse" data-bs-target="#navbaSupportedContent"
			aria-controls="navbarSupportedContent" aria-expand="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>

		<div class="collapse navbar-collapse" id="navbarSupportedContent">
			<ul class="navbar-nav me-auto mb-2 mb-lg-0">
				<li class="nav-item"><a class="nav-link active" href="index.jsp">HOME</a></li>
				<li class="nav-item"><a class="nav-link active"
					href="doctor.jsp">DOCTOR</a></li>

				<li class="nav-item"><a class="nav-link active"
					href="viewdoctor.jsp">VIEW DOCTOR</a></li>
				<li class="nav-item"><a class="nav-link active"
					href="patient.jsp">PATIENT</a></li>

			</ul>

			<form class="d-flex">
				<div class="dropdown">
					<button class="btn btn-light dropdown-toggle" type="button"
						id="dropdownMenuButton1" data-bs-toggle="dropdown"
						aria-expanded="false">Admin</button>
					<ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
						<li><a class="Dropdown-item text-danger" href="../adminlogout">
								<i class="fas fa-sign-out-alt me-2"></i> Logout
						</a></li>
					</ul>
				</div>
			</form>









		</div>

	</div>
</nav>