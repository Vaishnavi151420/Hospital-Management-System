
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Change Password</title>

<%@ include file="../component/allcss.jsp"%>

<style>
.password-card {
	border: none;
	border-radius: 10px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
}

.password-title {
	color: #198754;
	font-weight: 600;
}

.form-control {
	padding: 10px;
	border-radius: 6px;
}

.btn-change {
	background-color: #198754;
	color: white;
	padding: 9px 25px;
	border: none;
	border-radius: 6px;
}

.btn-change:hover {
	background-color: #146c43;
	color: white;
}
</style>
</head>

<body>

	<%@ include file="component/navbar.jsp"%>
	
	<c:if test="${empty userObj }">
	<c:redirect url="user_login.jsp"></c:redirect>
	</c:if>
	
	
	

	<div class="container p-5">
		<div class="row justify-content-center">
			<div class="col-md-6 col-lg-5">

				<div class="card password-card">
					<div class="card-body p-4">

						<h3 class="text-center password-title mb-4">Change Password</h3>

						<c:if test="${not empty succMsg}">
							<div class="text-center text-success mb-3">${succMsg}</div>
							<c:remove var="succMsg" scope="session" />
						</c:if>

						<c:if test="${not empty errorMsg}">
							<p class="text-center text-danger mb-3">${errorMsg}</p>
							<c:remove var="errorMsg" scope="session" />
						</c:if>

						<form action="userchangePass" method="post">

							<div class="mb-3">
								<label class="form-label">Enter new Password</label> <input
									type="password" name="newPassword" class="form-control"
									placeholder="Enter new password" required>
							</div>

							<div class="mb-3">
								<label class="form-label">Enter current Password</label> <input
									type="password" name="oldPassword" class="form-control"
									placeholder="Enter current password" required>
							</div>



							<div class="text-center mt-4">

								<input type="hidden" name="uid"
									value="${sessionScope.userObj.id}">
								<button type="submit" class="btn btn-change">
									<i class="fas fa-key me-2"></i> Change Password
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
