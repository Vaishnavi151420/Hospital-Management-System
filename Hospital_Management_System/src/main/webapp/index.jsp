
<%@page import="com.db.DBConnect"%>
<%@page import="java.sql.Connection"%>



<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Index Page</title>
<%@include file="component/allcss.jsp"%>

</head>
<body>
	<%@include file="component/navbar.jsp"%>


	<div id="carouselExampleCaptions" class="carousel slide"
		data-bs-ride="carousel">
		<div class="carousel-indicators">
			<button type="button" data-bs-target="#carouselExampleCaptions"
				data-bs-slide-to="0" class="active" aria-current="true"
				aria-label="Slide 1"></button>
			<button type="button" data-bs-target="#carouselExampleCaptions"
				data-bs-slide-to="1" aria-label="Slide 2"></button>
			<button type="button" data-bs-target="#carouselExampleCaptions"
				data-bs-slide-to="2" aria-label="Slide 3"></button>
		</div>
		<div class="carousel-inner">
			<div class="carousel-item active">
				<img src="img/doc7.jpg" class="d-block w-100" alt="..."
					height="470px">
				<div class="carousel-caption d-none d-md-block">
					<!-- <h5>First slide label</h5>
					<p>Some representative placeholder content for the first slide.</p> -->
				</div>
			</div>
			<div class="carousel-item">
				<img src="img/doc5.jpg" class="d-block w-100" alt="..."
					height="470px">
				<div class="carousel-caption d-none d-md-block">
					<
					<!-- h5>Second slide label</h5>
					<p>Some representative placeholder content for the second
						slide.</p> -->
				</div>
			</div>
			<div class="carousel-item">
				<img src="img/doc3.jpg" class="d-block w-100" alt="..."
					height="470px">
				<div class="carousel-caption d-none d-md-block">
					<!-- <h5>Third slide label</h5>
					<p>Some representative placeholder content for the third slide.</p> -->
				</div>
			</div>
		</div>
		<button class="carousel-control-prev" type="button"
			data-bs-target="#carouselExampleCaptions" data-bs-slide="prev">
			<span class="carousel-control-prev-icon" aria-hidden="true"></span> <span
				class="visually-hidden">Previous</span>
		</button>
		<button class="carousel-control-next" type="button"
			data-bs-target="#carouselExampleCaptions" data-bs-slide="next">
			<span class="carousel-control-next-icon" aria-hidden="true"></span> <span
				class="visually-hidden">Next</span>
		</button>
	</div>


	<div class="container py-5">

		<p class="text-center fs-2 fw-bold mb-4">Key Features of Our
			Hospital</p>

		<div class="row align-items-center">

			<!-- Left Side: Feature Cards -->
			<div class="col-md-8">

				<div class="row g-3">

					<!-- Card 1 -->
					<div class="col-md-6">
						<div class="card h-100 border-0 shadow rounded-3">
							<div class="card-body p-4">
								<i class="fa-solid fa-shield-heart fs-2 text-success"></i>
								<p class="fs-5 fw-bold mt-3 mb-2">100% Patient Safety</p>
								<p class="text-muted mb-0">Your safety and well-being are
									always our priority.</p>
							</div>
						</div>
					</div>

					<!-- Card 2 -->
					<div class="col-md-6">
						<div class="card h-100 border-0 shadow rounded-3">
							<div class="card-body p-4">
								<i class="fa-solid fa-hospital fs-2 text-success"></i>
								<p class="fs-5 fw-bold mt-3 mb-2">Clean Environment</p>
								<p class="text-muted mb-0">A hygienic and peaceful
									environment for every patient.</p>
							</div>
						</div>
					</div>

					<!-- Card 3 -->
					<div class="col-md-6">
						<div class="card h-100 border-0 shadow rounded-3">
							<div class="card-body p-4">
								<i class="fa-solid fa-user-doctor fs-2 text-success"></i>
								<p class="fs-5 fw-bold mt-3 mb-2">Friendly Doctors</p>
								<p class="text-muted mb-0">Experienced doctors providing
									compassionate care.</p>
							</div>
						</div>
					</div>

					<!-- Card 4 -->
					<div class="col-md-6">
						<div class="card h-100 border-0 shadow rounded-3">
							<div class="card-body p-4">
								<i class="fa-solid fa-microscope fs-2 text-success"></i>
								<p class="fs-5 fw-bold mt-3 mb-2">Advanced Medical Research
								</p>
								<p class="text-muted mb-0">Modern technology for better
									healthcare solutions.</p>
							</div>
						</div>
					</div>

				</div>
			</div>

			<!-- Right Side: Doctor Image -->
			<div class="col-md-4 mt-4 mp-2">
				<img src="img/doc8.jpg" class="img-fluid rounded-3 shadow w-100"
					alt="Hospital Doctor">
			</div>

		</div>
	</div>




	<div class="container p-2">

		<p class="text-center fs-2">Our Team</p>

		<div class="row g-4">

			<!-- Card 1 -->
			<div class="col-md-3">
				<div class="card h-100 paint-card">
					<div class="card-body text-center">

						<div class="ratio ratio-1x1 overflow-hidden rounded">
							<img src="img/card1.png" class="w-100 h-100 object-fit-cover"
								alt="Team Member">
						</div>

						<p class="fw-bold fs-5 mt-3 mb-1">Samunai Simi</p>
						<p class="text-muted mb-0">(CEO & Chairman)</p>

					</div>
				</div>
			</div>

			<!-- Card 2 -->
			<div class="col-md-3">
				<div class="card h-100 paint-card">
					<div class="card-body text-center">

						<div class="ratio ratio-1x1 overflow-hidden rounded">
							<img src="img/card2.png" class="w-100 h-100 object-fit-cover"
								alt="Team Member">
						</div>

						<p class="fw-bold fs-5 mt-3 mb-1">Devika Singh</p>
						<p class="text-muted mb-0">(Co-Founder)</p>

					</div>
				</div>
			</div>

			<!-- Card 3 -->
			<div class="col-md-3">
				<div class="card h-100 paint-card">
					<div class="card-body text-center">

						<div class="ratio ratio-1x1 overflow-hidden rounded">
							<img src="img/card3.png" class="w-100 h-100 object-fit-cover"
								alt="Team Member">
						</div>

						<p class="fw-bold fs-5 mt-3 mb-1">Sameer Patil</p>
						<p class="text-muted mb-0">Surgeon</p>

					</div>
				</div>
			</div>

			<!-- Card 4 -->
			<div class="col-md-3">
				<div class="card h-100 paint-card">
					<div class="card-body text-center">

						<div class="ratio ratio-1x1 overflow-hidden rounded">
							<img src="img/card4.png" class="w-100 h-100 object-fit-cover"
								alt="Team Member">
						</div>

						<p class="fw-bold fs-5 mt-3 mb-1">Priyanka Rane</p>
						<p class="text-muted mb-0">General Surgeon</p>

					</div>
				</div>
			</div>

		</div>
	</div>

	<%@include file="component/footer.jsp"%>

</body>
</html>