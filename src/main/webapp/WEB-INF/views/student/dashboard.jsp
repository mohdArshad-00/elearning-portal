<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Student Dashboard" scope="request"/>
<%@ include file="../includes/header.jsp" %>

<div class="container my-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="h3 fw-bold mb-1">Welcome back, <c:out value="${sessionScope.currentUser.fullName}"/></h1>
            <p class="text-muted mb-0">Track your enrolled courses, lecture progress, and earned certificates.</p>
        </div>
        <a href="${pageContext.request.contextPath}/courses" class="btn btn-primary">Browse Courses</a>
    </div>

    <div class="row g-4 mb-5">
        <div class="col-md-4">
            <div class="card stat-card p-3">
                <small class="text-muted">Enrolled Courses</small>
                <h2 class="fw-bold mb-0">${enrolledCount}</h2>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card stat-card p-3" style="border-left-color: #16a34a;">
                <small class="text-muted">Completed Courses</small>
                <h2 class="fw-bold mb-0">${completedCount}</h2>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card stat-card p-3" style="border-left-color: #d97706;">
                <small class="text-muted">Certificates Earned</small>
                <h2 class="fw-bold mb-0">${certificateCount}</h2>
            </div>
        </div>
    </div>

    <h4 class="fw-bold mb-3">Continue Learning</h4>
    <c:if test="${empty enrollments}">
        <div class="alert alert-light border">
            You have not enrolled in any courses yet. <a href="${pageContext.request.contextPath}/courses">Explore the catalog</a> to get started!
        </div>
    </c:if>
    <div class="row g-4">
        <c:forEach var="enr" items="${enrollments}">
            <div class="col-md-6">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start mb-2">
                            <span class="badge bg-primary-subtle text-primary">${enr.categoryName}</span>
                            <c:if test="${enr.completed}">
                                <span class="badge bg-success">Completed</span>
                            </c:if>
                        </div>
                        <h5 class="fw-bold"><c:out value="${enr.courseTitle}"/></h5>
                        <p class="small text-muted mb-3">Instructor: <c:out value="${enr.instructorName}"/></p>
                        <div class="progress mb-2" style="height: 10px;">
                            <div class="progress-bar ${enr.completed ? 'bg-success' : 'bg-primary'}" style="width: ${enr.progressPercent}%"></div>
                        </div>
                        <div class="d-flex justify-content-between align-items-center">
                            <small class="text-muted">${enr.progressPercent}% complete</small>
                            <a href="${pageContext.request.contextPath}/student/learn?courseId=${enr.courseId}" class="btn btn-sm btn-primary">
                                ${enr.completed ? 'Review Course' : 'Resume'}
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<%@ include file="../includes/footer.jsp" %>
