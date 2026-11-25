<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="${course.title}" scope="request"/>
<%@ include file="includes/header.jsp" %>

<div class="container my-5">
    <div class="row g-4">
        <div class="col-lg-8">
            <span class="badge bg-primary mb-2">${course.categoryName}</span>
            <span class="badge bg-secondary mb-2">${course.level}</span>
            <h1 class="fw-bold mb-3"><c:out value="${course.title}"/></h1>
            <p class="lead text-muted"><c:out value="${course.description}"/></p>
            <p class="small text-muted">
                Created by <strong><c:out value="${course.instructorName}"/></strong> &bull;
                ${course.durationHours} hours &bull; ${course.enrolledCount} student(s) enrolled
            </p>

            <h4 class="fw-bold mt-4 mb-3">Course Curriculum (${lectures.size()} Lectures)</h4>
            <c:if test="${empty lectures}">
                <div class="alert alert-light border">No lectures have been added to this course yet.</div>
            </c:if>
            <div class="list-group shadow-sm">
                <c:forEach var="lec" items="${lectures}" varStatus="st">
                    <div class="list-group-item d-flex justify-content-between align-items-center">
                        <div>
                            <span class="badge bg-light text-dark border me-2">#${st.index + 1}</span>
                            <strong><c:out value="${lec.title}"/></strong>
                        </div>
                        <span class="text-muted small"><i class="bi bi-clock me-1"></i>${lec.durationMinutes} min</span>
                    </div>
                </c:forEach>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="card shadow-sm sticky-top" style="top: 80px;">
                <img src="${course.thumbnailUrl}" class="card-img-top course-thumb" alt="${course.title}">
                <div class="card-body">
                    <h5 class="fw-bold mb-3">Free Enrollment</h5>
                    <c:choose>
                        <c:when test="${empty sessionScope.currentUser}">
                            <a href="${pageContext.request.contextPath}/login" class="btn btn-primary w-100 btn-lg">Sign In to Enroll</a>
                        </c:when>
                        <c:when test="${sessionScope.currentUser.role == 'STUDENT' && isEnrolled}">
                            <a href="${pageContext.request.contextPath}/student/learn?courseId=${course.id}" class="btn btn-success w-100 btn-lg">
                                <i class="bi bi-play-fill me-1"></i>Continue Learning
                            </a>
                        </c:when>
                        <c:when test="${sessionScope.currentUser.role == 'STUDENT'}">
                            <form method="post" action="${pageContext.request.contextPath}/student/enroll">
                                <input type="hidden" name="courseId" value="${course.id}">
                                <button type="submit" class="btn btn-primary w-100 btn-lg">Enroll Now</button>
                            </form>
                        </c:when>
                        <c:otherwise>
                            <div class="alert alert-secondary small mb-0">Sign in with a Student account to enroll in courses.</div>
                        </c:otherwise>
                    </c:choose>
                    <hr>
                    <ul class="list-unstyled small text-muted mb-0">
                        <li class="mb-2"><i class="bi bi-check-circle text-success me-2"></i>Full lifetime access</li>
                        <li class="mb-2"><i class="bi bi-check-circle text-success me-2"></i>Track lecture progress</li>
                        <li><i class="bi bi-award text-success me-2"></i>Certificate of completion at 100%</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
