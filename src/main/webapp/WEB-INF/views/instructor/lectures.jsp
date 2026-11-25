<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Manage Lectures" scope="request"/>
<%@ include file="../includes/header.jsp" %>

<div class="container my-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <a href="${pageContext.request.contextPath}/instructor/courses" class="small text-decoration-none">&larr; Back to My Courses</a>
            <h1 class="h3 fw-bold mb-0">Lectures: <c:out value="${course.title}"/></h1>
        </div>
        <a href="${pageContext.request.contextPath}/instructor/lecture/new?courseId=${course.id}" class="btn btn-primary">+ Add Lecture</a>
    </div>

    <div class="card shadow-sm">
        <div class="table-responsive">
            <table class="table table-hover mb-0 align-middle">
                <thead class="table-light">
                <tr><th>Order</th><th>Title</th><th>Duration</th><th>Video URL</th><th>Actions</th></tr>
                </thead>
                <tbody>
                <c:forEach var="l" items="${lectures}">
                    <tr>
                        <td><span class="badge bg-secondary">#${l.orderIndex}</span></td>
                        <td class="fw-semibold"><c:out value="${l.title}"/></td>
                        <td>${l.durationMinutes} min</td>
                        <td class="small text-muted"><c:out value="${l.videoUrl}"/></td>
                        <td class="d-flex gap-1">
                            <a href="${pageContext.request.contextPath}/instructor/lecture/edit?courseId=${course.id}&id=${l.id}" class="btn btn-sm btn-outline-secondary">Edit</a>
                            <form method="post" action="${pageContext.request.contextPath}/instructor/lecture/delete" class="confirm-delete">
                                <input type="hidden" name="courseId" value="${course.id}">
                                <input type="hidden" name="id" value="${l.id}">
                                <button type="submit" class="btn btn-sm btn-outline-danger">Delete</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty lectures}">
                    <tr><td colspan="5" class="text-center text-muted py-4">No lectures yet. Click "+ Add Lecture" to create one.</td></tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@ include file="../includes/footer.jsp" %>
