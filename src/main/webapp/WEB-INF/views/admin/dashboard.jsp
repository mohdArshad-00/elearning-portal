<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Admin Dashboard" scope="request"/>
<%@ include file="../includes/header.jsp" %>

<div class="container my-5">
    <h1 class="h3 fw-bold mb-4">Administrator Dashboard</h1>

    <div class="row g-4 mb-5">
        <div class="col-md-3"><div class="card stat-card p-3"><small class="text-muted">Total Users</small><h2 class="fw-bold mb-0">${totalUsers}</h2><small class="text-muted">${totalStudents} students &bull; ${totalInstructors} instructors</small></div></div>
        <div class="col-md-3"><div class="card stat-card p-3" style="border-left-color:#16a34a;"><small class="text-muted">Total Courses</small><h2 class="fw-bold mb-0">${totalCourses}</h2></div></div>
        <div class="col-md-3"><div class="card stat-card p-3" style="border-left-color:#7c3aed;"><small class="text-muted">Enrollments</small><h2 class="fw-bold mb-0">${totalEnrollments}</h2></div></div>
        <div class="col-md-3"><div class="card stat-card p-3" style="border-left-color:#d97706;"><small class="text-muted">Certificates Issued</small><h2 class="fw-bold mb-0">${totalCertificates}</h2></div></div>
    </div>

    <div class="card shadow-sm">
        <div class="card-header bg-white fw-bold">Recent Enrollments</div>
        <div class="table-responsive">
            <table class="table table-hover mb-0 align-middle">
                <thead class="table-light">
                <tr><th>Student</th><th>Course</th><th>Progress</th><th>Status</th><th>Enrolled Date</th></tr>
                </thead>
                <tbody>
                <c:forEach var="e" items="${recentEnrollments}">
                    <tr>
                        <td><c:out value="${e.studentName}"/></td>
                        <td><c:out value="${e.courseTitle}"/></td>
                        <td>${e.progressPercent}%</td>
                        <td><span class="badge ${e.completed ? 'bg-success' : 'bg-primary'}">${e.completed ? 'Completed' : 'In Progress'}</span></td>
                        <td><fmt:formatDate value="${e.enrolledAt}" pattern="dd MMM yyyy HH:mm"/></td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@ include file="../includes/footer.jsp" %>
