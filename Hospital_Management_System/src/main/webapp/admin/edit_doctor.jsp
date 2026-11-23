
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.dao.SpecialistDao"%>
<%@ page import="com.entity.Specialist"%>
<%@ page import="com.dao.DoctorDao"%>
<%@ page import="com.entity.Doctor"%>
<%@ page import="com.db.DBConnect"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Edit Doctor</title>

<%@include file="../component/allcss.jsp"%>

<style>
body {
    background-color: #f5f7fa;
}

.paint-card {
    box-shadow: 0 3px 12px rgba(0,0,0,0.12);
    border: none;
    border-radius: 10px;
    background-color: white;
}

.card-body {
    padding: 25px;
}

.fs-3 {
    font-weight: 600;
    color: #198754;
    margin-bottom: 25px;
}

.form-label {
    font-weight: 500;
    color: #333;
    margin-bottom: 7px;
}

.form-control {
    border-radius: 6px;
    padding: 10px;
    border: 1px solid #ced4da;
}

.form-control:focus {
    border-color: #198754;
    box-shadow: 0 0 5px rgba(25,135,84,0.2);
}

.btn-primary {
    background-color: #198754;
    border: none;
    padding: 10px 30px;
    border-radius: 6px;
}

.btn-primary:hover {
    background-color: #146c43;
}
</style>

</head>

<body>

<%@include file="navbar.jsp"%>

<%
String idParam = request.getParameter("id");

if (idParam == null || !idParam.matches("\\d+")) {
    response.sendRedirect("doctor.jsp");
    return;
}

int id = Integer.parseInt(idParam);

DoctorDao dao = new DoctorDao(DBConnect.getConn());
Doctor d = dao.getDoctorById(id);

if (d == null) {
    response.sendRedirect("doctor.jsp");
    return;
}

SpecialistDao sdao = new SpecialistDao(DBConnect.getConn());
List<Specialist> specialistList = sdao.getAllSpecialist();
%>

<div class="container p-4">

    <div class="row justify-content-center">

        <div class="col-md-6">

            <div class="card paint-card">

                <div class="card-body">

                    <p class="fs-3 text-center">Edit Doctor Details</p>

                    <c:if test="${not empty succMsg}">
                        <p class="text-center text-success">${succMsg}</p>
                        <c:remove var="succMsg" scope="session"/>
                    </c:if>

                    <c:if test="${not empty errorMsg}">
                        <p class="text-center text-danger">${errorMsg}</p>
                        <c:remove var="errorMsg" scope="session"/>
                    </c:if>

                    <form action="../updateDoctor" method="post">

                        <input type="hidden" name="id"
                               value="<%=d.getId()%>">

                        <div class="mb-3">
                            <label class="form-label">Full Name</label>
                            <input type="text" required name="fullname"
                                class="form-control"
                                value="<%=d.getFullName()%>">
                        </div>

                        <div class="mb-3">
                            <label class="form-label">DOB</label>
                            <input type="date" required name="dob"
                                class="form-control"
                                value="<%=d.getDob()%>">
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Qualification</label>
                            <input type="text" required name="qualification"
                                class="form-control"
                                value="<%=d.getQualification()%>">
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Specialist</label>

                            <select required name="specialist"
                                    class="form-control">

                                <option value="">-- Select Specialist --</option>

                                <%
                                for (Specialist s : specialistList) {
                                %>

                                <option value="<%=s.getId()%>"
                                    <%=String.valueOf(s.getId()).equals(
                                        String.valueOf(d.getSpecialist()))
                                        ? "selected" : ""%>>

                                    <%=s.getSpecialistName()%>

                                </option>

                                <%
                                }
                                %>

                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" required name="email"
                                class="form-control"
                                value="<%=d.getEmail()%>">
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Mob No</label>
                            <input type="tel" required name="mobno"
                                class="form-control"
                                pattern="[0-9]{10}"
                                maxlength="10"
                                minlength="10"
                                value="<%=d.getMobno()%>">
                        </div>

                        <div class="mb-3">
                            <label class="form-label">
                                New Password (Optional)
                            </label>

                            <input type="password" name="password"
                                class="form-control"
                                placeholder="Leave blank to keep current password">
                        </div>

                        <div class="text-center">

                            <button type="submit" 
                                class="btn btn-primary col-md-12">
                                Update Doctor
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
