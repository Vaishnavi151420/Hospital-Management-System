
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.dao.AppointmentDao"%>
<%@ page import="com.entity.Appointment"%>
<%@ page import="com.entity.Doctor"%>
<%@ page import="com.db.DBConnect"%>

<%@ page isELIgnored="false"%>


<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Patient Consultation</title>

<%@ include file="../component/allcss.jsp" %>

<style>
body {
    background: #f4f7fb;
    font-family: Arial, sans-serif;
}

.main-container {
    max-width: 850px;
    margin: 35px auto;
}

.comment-card {
    border: none;
    border-radius: 14px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.09);
    overflow: hidden;
    background: #fff;
}

.card-heading {
    background: #198754;
    color: white;
    padding: 20px 25px;
}

.card-heading h4 {
    font-weight: 600;
    margin-bottom: 7px;
}

.patient-image {
    width: 100%;
    height: 210px;
    object-fit: cover;
    display: block;
}

.card-body {
    padding: 30px;
}

.section-title {
    font-size: 19px;
    font-weight: 600;
    color: #198754;
    margin-bottom: 18px;
}

.patient-info {
    background: #f8faf9;
    padding: 22px;
    border-radius: 10px;
    border: 1px solid #e8efeb;
}

.form-label {
    font-weight: 600;
    color: #344054;
    font-size: 14px;
    margin-bottom: 8px;
}

.form-control {
    padding: 11px 13px;
    border: 1px solid #dce3e9;
    border-radius: 7px;
    font-size: 14px;
}

.form-control:read-only {
    background: #ffffff;
    color: #555;
}

.form-control:focus {
    border-color: #198754;
    box-shadow: 0 0 0 0.15rem rgba(25,135,84,0.12);
}

textarea.form-control {
    resize: vertical;
    min-height: 120px;
    background: #fff;
}

.submit-btn {
    padding: 10px 24px;
    font-weight: 600;
    border-radius: 7px;
}

.back-btn {
    padding: 10px 24px;
    border-radius: 7px;
}

@media(max-width: 576px) {
    .card-body {
        padding: 20px;
    }

    .patient-image {
        height: 160px;
    }

    .patient-info {
        padding: 15px;
    }
}
</style>

</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="container main-container">

    <div class="card comment-card">

        <div class="card-heading">
            <h4>
                <i class="fas fa-user-md me-2"></i>
                Patient Consultation
            </h4>
            <p class="mb-0">
                Review patient details and add your comment.
            </p>
        </div>

        <img
            src="https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=1200"
            class="patient-image"
            alt="Doctor consultation">

        <form action="../updateStatus"
              method="post">

            <div class="card-body">

                <h5 class="section-title">
                    <i class="fas fa-user-injured me-2"></i>
                    Patient Details
                    
              
                </h5>
                
                
                <%
                int id =Integer.parseInt(request.getParameter("id"));
                AppointmentDao dao = new AppointmentDao(DBConnect.getConn());
                
                Appointment ap=dao.getAppointmentById(id);
                %>
                

                <div class="patient-info">

                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">Patient Name</label>
                            <input type="text"
                                   class="form-control"
                                   value="<%=ap.getFullName()%>"
                                   readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Age</label>
                            <input type="text"
                                   class="form-control"
                                   value="<%=ap.getAge()%>"
                                   readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Mobile Number</label>
                            <input type="text"
                                   class="form-control"
                                   value="<%=ap.getPhone()%>"
                                   readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Diseases</label>
                            <input type="text"
                                   class="form-control"
                                   value="<%=ap.getDiseases()%>"
                                   readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Gender</label>
                            <input type="text"
                                   class="form-control"
                                   value="<%=ap.getGender()%>"
                                   readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Appointment Date</label>
                            <input type="text"
                                   class="form-control"
                                   value="<%=ap.getAppointmentDate()%>"
                                   readonly>
                        </div>

                        

                    </div>

                </div>

                <input type="hidden"
                       name="id"
                       value="<%=ap.getId()%>">
                       
                 <input type="hidden"
                       name="did"
                       value="<%=ap.getDoctorId()%>">      
                <hr class="my-4">

                <h5 class="section-title">
                    <i class="fas fa-pen me-2"></i>
                    Doctor's Comment
                </h5>

                <div class="mb-4">
                    <label class="form-label">Enter Your Comment</label>

                    <textarea
                        name="comm"
                        class="form-control"
                        rows="5"
                        placeholder="Write your consultation remarks here..."
                        required></textarea>
                </div>
                

                <div class="d-flex justify-content-between">

                    <a href="view_patients.jsp"
                       class="btn btn-secondary back-btn">
                        <i class="fas fa-arrow-left me-1"></i>
                        Back
                    </a>

                    <button type="submit"
                            class="btn btn-success submit-btn">
                        <i class="fas fa-paper-plane me-1"></i>
                        Submit Comment
                    </button>

                </div>

            </div>

        </form>

    </div>

</div>

</body>
</html>