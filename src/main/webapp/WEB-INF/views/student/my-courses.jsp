<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="My Courses" scope="request"/>
<%@ include file="../includes/header.jsp" %>

<div class="container my-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1 class="h3 fw-bold mb-0">My Enrolled Courses</h1>
        <div class="btn-group">
            <a href="${pageContext.request.contextPath}/student/my-courses" class="btn btn-sm ${empty activeFilter ? 'btn-primary' : 'btn-outline-primary'}">All</a>
            <a href="${pageContext.request.contextPath}/student/my-courses?filter=in-progress" class="btn btn-sm ${activeFilter == 'in-progress' ? 'btn-primary' : 'btn-outline-primary'}">In Progress</a>
            <a href="${pageContext.request.contextPath}/student/my-courses?filter=completed" class="btn btn-sm ${activeFilter == 'completed' ? 'btn-primary' : 'btn-outline-primary'}">Completed</a>
        </div>
    </div>

    <c:if test="${empty enrollments}">
        <div class="alert alert-info">No enrolled courses found for this filter.</div>
    </c:if>

    <div class="row g-4">
        <c:forEach var="enr" items="${enrollments}">
            <div class="col-md-4">
                <div class="card h-100 course-card">
                    <img src="${enr.courseThumbnail}" class="card-img-top course-thumb" alt="${enr.courseTitle}">
                    <div class="card-body d-flex flex-column">
                        <span class="badge bg-primary-subtle text-primary align-self-start mb-2">${enr.categoryName}</span>
                        <h5 class="card-title"><c:out value="${enr.courseTitle}"/></h5>
                        <p class="small text-muted">By <c:out value="${enr.instructorName}"/></p>
                        <div class="progress mb-2 mt-auto" style="height: 8px;">
                            <div class="progress-bar ${enr.completed ? 'bg-success' : 'bg-primary'}" style="width: ${enr.progressPercent}%"></div>
                        </div>
                        <small class="text-muted mb-3">${enr.progressPercent}% Completed</small>
                        <a href="${pageContext.request.contextPath}/student/learn?courseId=${enr.courseId}" class="btn btn-primary w-100">Open Course Player</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<%@ include file="../includes/footer.jsp" %>
