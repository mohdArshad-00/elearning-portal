<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Learn - ${course.title}" scope="request"/>
<%@ include file="../includes/header.jsp" %>

<div class="container-fluid my-4 px-4">
    <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
        <div>
            <a href="${pageContext.request.contextPath}/student/my-courses" class="text-decoration-none small">&larr; Back to My Courses</a>
            <h2 class="h4 fw-bold mb-0"><c:out value="${course.title}"/></h2>
        </div>
        <div class="d-flex align-items-center gap-3">
            <div style="width: 180px;">
                <div class="small text-muted mb-1">Progress: <strong>${enrollment.progressPercent}%</strong></div>
                <div class="progress" style="height: 8px;">
                    <div class="progress-bar ${enrollment.completed ? 'bg-success' : 'bg-primary'}" style="width: ${enrollment.progressPercent}%"></div>
                </div>
            </div>
            <c:if test="${enrollment.completed}">
                <a href="${pageContext.request.contextPath}/student/certificates" class="btn btn-success btn-sm">
                    <i class="bi bi-award me-1"></i>View Certificate
                </a>
            </c:if>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-lg-8">
            <c:choose>
                <c:when test="${not empty activeLecture}">
                    <div class="card shadow-sm">
                        <c:if test="${not empty activeLecture.videoUrl}">
                            <div class="ratio ratio-16x9 bg-dark">
                                <iframe src="${activeLecture.videoUrl}" title="${activeLecture.title}" allowfullscreen></iframe>
                            </div>
                        </c:if>
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
                                <h4 class="fw-bold mb-0"><c:out value="${activeLecture.title}"/></h4>
                                <form method="post" action="${pageContext.request.contextPath}/student/progress">
                                    <input type="hidden" name="courseId" value="${course.id}">
                                    <input type="hidden" name="lectureId" value="${activeLecture.id}">
                                    <input type="hidden" name="completed" value="${!activeLecture.completed}">
                                    <button type="submit" class="btn ${activeLecture.completed ? 'btn-outline-secondary' : 'btn-success'}">
                                        <i class="bi ${activeLecture.completed ? 'bi-x-circle' : 'bi-check-circle'} me-1"></i>
                                        ${activeLecture.completed ? 'Mark as Incomplete' : 'Mark as Complete'}
                                    </button>
                                </form>
                            </div>
                            <p class="text-muted"><c:out value="${activeLecture.content}"/></p>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="alert alert-info">This course does not have any lectures yet.</div>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="col-lg-4">
            <div class="card shadow-sm">
                <div class="card-header bg-white fw-bold">Course Lectures (${lectures.size()})</div>
                <div class="list-group list-group-flush">
                    <c:forEach var="lec" items="${lectures}" varStatus="st">
                        <a href="${pageContext.request.contextPath}/student/learn?courseId=${course.id}&lectureId=${lec.id}"
                           class="list-group-item list-group-item-action d-flex justify-content-between align-items-center ${activeLecture.id == lec.id ? 'active' : ''}">
                            <div>
                                <i class="bi ${lec.completed ? 'bi-check-circle-fill text-success' : 'bi-circle'} me-2"></i>
                                <span>${st.index + 1}. <c:out value="${lec.title}"/></span>
                            </div>
                            <small>${lec.durationMinutes}m</small>
                        </a>
                    </c:forEach>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="../includes/footer.jsp" %>
