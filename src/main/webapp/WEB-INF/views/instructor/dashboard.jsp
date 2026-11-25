<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Instructor Dashboard" scope="request"/>
<%@ include file="../includes/header.jsp" %>

<div class="container my-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="h3 fw-bold mb-1">Instructor Workspace</h1>
            <p class="text-muted mb-0">Manage your courses, lectures, and student engagement.</p>
        </div>
        <a href="${pageContext.request.contextPath}/instructor/course/new" class="btn btn-primary">
            <i class="bi bi-plus-lg me-1"></i>Create New Course
        </a>
    </div>

    <div class="row g-4 mb-5">
        <div class="col-md-3"><div class="card stat-card p-3"><small class="text-muted">Total Courses</small><h2 class="fw-bold mb-0">${totalCourses}</h2></div></div>
        <div class="col-md-3"><div class="card stat-card p-3" style="border-left-color:#16a34a;"><small class="text-muted">Published</small><h2 class="fw-bold mb-0">${publishedCourses}</h2></div></div>
        <div class="col-md-3"><div class="card stat-card p-3" style="border-left-color:#7c3aed;"><small class="text-muted">Total Lectures</small><h2 class="fw-bold mb-0">${totalLectures}</h2></div></div>
        <div class="col-md-3"><div class="card stat-card p-3" style="border-left-color:#d97706;"><small class="text-muted">Enrolled Students</small><h2 class="fw-bold mb-0">${totalStudents}</h2></div></div>
    </div>

    <div class="card shadow-sm">
        <div class="card-header bg-white d-flex justify-content-between align-items-center">
            <strong>My Courses Overview</strong>
            <a href="${pageContext.request.contextPath}/instructor/courses" class="btn btn-sm btn-outline-primary">Manage All</a>
        </div>
        <div class="table-responsive">
            <table class="table table-hover mb-0 align-middle">
                <thead class="table-light">
                <tr><th>Course</th><th>Category</th><th>Lectures</th><th>Students</th><th>Status</th><th>Action</th></tr>
                </thead>
                <tbody>
                <c:forEach var="c" items="${courses}">
                    <tr>
                        <td class="fw-semibold"><c:out value="${c.title}"/></td>
                        <td><c:out value="${c.categoryName}"/></td>
                        <td>${c.lectureCount}</td>
                        <td>${c.enrolledCount}</td>
                        <td><span class="badge ${c.published ? 'bg-success' : 'bg-secondary'}">${c.published ? 'Published' : 'Draft'}</span></td>
                        <td>
                            <a href="${pageContext.request.contextPath}/instructor/lectures?courseId=${c.id}" class="btn btn-sm btn-outline-primary">Lectures</a>
                            <a href="${pageContext.request.contextPath}/instructor/course/edit?id=${c.id}" class="btn btn-sm btn-outline-secondary">Edit</a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@ include file="../includes/footer.jsp" %>
