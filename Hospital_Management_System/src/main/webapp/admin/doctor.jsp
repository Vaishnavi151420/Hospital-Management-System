
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.dao.SpecialistDao" %>
<%@ page import="com.entity.Specialist" %>
<%@ page import="com.db.DBConnect" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Doctor</title>

    <%@ include file="../component/allcss.jsp" %>

    <style>
        body {
            background-color: #f5f7fa;
        }

        .paint-card {
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.12);
            border: none;
            border-radius: 10px;
            background-color: white;
        }

        .card-body {
            padding: 25px;
        }

        .form-title {
            font-size: 24px;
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
            box-shadow: 0 0 5px rgba(25, 135, 84, 0.2);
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

    <%@ include file="navbar.jsp" %>

    <div class="container py-5">

        <div class="row justify-content-center">

            <div class="col-md-6 col-lg-5">

                <div class="card paint-card">

                    <div class="card-body">

                        <p class="form-title text-center">
                            Add Doctor
                        </p>

                        <c:if test="${not empty succMsg}">
                            <div class="alert alert-success text-center">
                                ${succMsg}
                            </div>
                            <c:remove var="succMsg" scope="session"/>
                        </c:if>

                        <c:if test="${not empty errorMsg}">
                            <div class="alert alert-danger text-center">
                                ${errorMsg}
                            </div>
                            <c:remove var="errorMsg" scope="session"/>
                        </c:if>

                        <form action="../addDoctor" method="post">

                            <div class="mb-3">
                                <label class="form-label">Full Name</label>
                                <input type="text"
                                       required
                                       name="fullname"
                                       class="form-control"
                                       placeholder="Enter full name">
                            </div>

                            <div class="mb-3">
                                <label class="form-label">DOB</label>
                                <input type="date"
                                       required
                                       name="dob"
                                       class="form-control">
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Qualification</label>
                                <input type="text"
                                       required
                                       name="qualification"
                                       class="form-control"
                                       placeholder="Enter qualification">
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Specialist</label>

                                <select required
                                        name="specialist"
                                        class="form-control">

                                    <option value="">
                                        -- Select Specialist --
                                    </option>

                                    <%
                                        SpecialistDao dao =
                                            new SpecialistDao(DBConnect.getConn());

                                        List<Specialist> list =
                                            dao.getAllSpecialist();

                                        if (list != null) {
                                            for (Specialist s : list) {
                                    %>

                                    <option value="<%=s.getId()%>">
                                        <%=s.getSpecialistName()%>
                                    </option>

                                    <%
                                            }
                                        }
                                    %>

                                </select>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Email</label>
                                <input type="email"
                                       required
                                       name="email"
                                       class="form-control"
                                       placeholder="Enter email">
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Mobile Number</label>
                                <input type="tel"
                                       required
                                       name="mobno"
                                       id="mobno"
                                       class="form-control"
                                       pattern="[0-9]{10}"
                                       maxlength="10"
                                       minlength="10"
                                       placeholder="Enter 10-digit mobile number"
                                       title="Please enter a valid 10-digit mobile number">
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Password</label>
                                <input type="password"
                                       required
                                       name="password"
                                       class="form-control"
                                       placeholder="Enter password">
                            </div>

                            <div class="text-center mt-4">
                                <button type="submit"
                                        class="btn btn-primary col-md-12">
                                    Add Doctor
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

