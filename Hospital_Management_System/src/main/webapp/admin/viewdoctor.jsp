
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.dao.DoctorDao" %>
<%@ page import="com.entity.Doctor" %>
<%@ page import="com.db.DBConnect" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Doctor Details</title>

<%@ include file="../component/allcss.jsp" %>

<style>

body {
    background-color: #f8f9fa;
}

.paint-card {
    border: none;
    border-radius: 10px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.12);
}

.doctor-card-title {
    font-size: 25px;
    font-weight: 600;
    text-align: center;
    margin-bottom: 25px;
    color: #198754;
}

.table-container {
    width: 100%;
    overflow-x: auto;
}

.doctor-table {
    width: 100%;
    min-width: 900px;
    border-collapse: collapse;
    margin-bottom: 0;
    vertical-align: middle;
}

.doctor-table thead th {
    background-color: #198754;
    color: white;
    font-size: 14px;
    font-weight: 600;
    text-align: center;
    padding: 14px 10px;
    white-space: nowrap;
}

.doctor-table tbody td {
    text-align: center;
    padding: 12px 10px;
    font-size: 14px;
    color: #444;
    white-space: nowrap;
}

.doctor-table tbody tr:nth-child(even) {
    background-color: #f5f9f6;
}

.doctor-table tbody tr:hover {
    background-color: #e8f5ed;
}

.action-buttons {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 8px;
}

.action-buttons form {
    margin: 0;
}

.action-buttons .btn {
    min-width: 65px;
    font-size: 13px;
    padding: 5px 10px;
}

</style>

</head>

<body>
<%@include file="navbar.jsp"%>

<div class="container-fluid py-4">

    <div class="row justify-content-center">

        <div class="col-12">

            <div class="card paint-card">

                <div class="card-body p-4">

                    <p class="doctor-card-title">
                        <i class="fa-solid fa-user-doctor"></i>
                        Doctor Details
                    </p>

                    <!-- Success Message -->
                    <c:if test="${not empty succMsg}">
                        <div class="alert alert-success text-center">
                            ${succMsg}
                        </div>
                        <c:remove var="succMsg" scope="session"/>
                    </c:if>

                    <!-- Error Message -->
                    <c:if test="${not empty errorMsg}">
                        <div class="alert alert-danger text-center">
                            ${errorMsg}
                        </div>
                        <c:remove var="errorMsg" scope="session"/>
                    </c:if>

                    <div class="table-container">

                        <table class="table table-bordered table-hover doctor-table">

                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Full Name</th>
                                    <th>DOB</th>
                                    <th>Qualification</th>
                                    <th>Specialist</th>
                                    <th>Email</th>
                                    <th>Mobile No.</th>
                                    <th>Action</th>
                                </tr>
                            </thead>

                            <tbody>

                                <%
                                DoctorDao dao2 = new DoctorDao(DBConnect.getConn());
                                List<Doctor> list2 = dao2.getAllDoctor();

                                int count = 1;

                                if (list2 != null && !list2.isEmpty()) {

                                    for (Doctor d : list2) {

                                        String dob = d.getDob();
                                        String formattedDob = "";

                                        if (dob != null && !dob.isEmpty()) {
                                            try {
                                                java.time.LocalDate date =
                                                    java.time.LocalDate.parse(dob);

                                                formattedDob = date.format(
                                                    java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy")
                                                );

                                            } catch (Exception e) {
                                                formattedDob = dob;
                                            }
                                        }
                                %>

                                <tr>

                                    <td><%=count++%></td>

                                    <td><%=d.getFullName()%></td>

                                    <td><%=formattedDob%></td>

                                    <td><%=d.getQualification()%></td>

                                    <td><%=d.getSpecialist()%></td>

                                    <td><%=d.getEmail()%></td>

                                    <td><%=d.getMobno()%></td>

                                    <td>

                                        <div class="action-buttons">

                                            <a href="edit_doctor.jsp?id=<%=d.getId()%>"
                                               class="btn btn-sm btn-primary">

                                                <i class="fa-solid fa-pen-to-square"></i>
                                                Edit

                                            </a>

                                            <form action="../deleteDoctor"
                                                  method="post"
                                                  onsubmit="return confirm('Are you sure you want to delete this doctor?');">

                                                <input type="hidden"
                                                       name="id"
                                                       value="<%=d.getId()%>">

                                                <button type="submit"
                                                        class="btn btn-sm btn-danger">

                                                    <i class="fa-solid fa-trash"></i>
                                                    Delete

                                                </button>

                                            </form>

                                        </div>

                                    </td>

                                </tr>

                                <%
                                    }

                                } else {
                                %>

                                <tr>
                                    <td colspan="8"
                                        class="text-center text-muted py-4">

                                        <i class="fa-solid fa-user-doctor fs-3 d-block mb-2"></i>

                                        No Doctor Records Found

                                    </td>
                                </tr>

                                <%
                                }
                                %>

                            </tbody>

                        </table>

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

</body>
</html>
