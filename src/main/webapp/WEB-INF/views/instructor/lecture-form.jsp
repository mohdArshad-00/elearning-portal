<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="${not empty lecture ? 'Edit Lecture' : 'Add Lecture'}" scope="request"/>
<%@ include file="../includes/header.jsp" %>

<div class="container my-5" style="max-width: 760px;">
    <h1 class="h3 fw-bold mb-1">${not empty lecture ? 'Edit Lecture' : 'Add Lecture'}</h1>
    <p class="text-muted mb-4">Course: <strong><c:out value="${course.title}"/></strong></p>

    <div class="card shadow-sm p-4">
        <form method="post" action="${pageContext.request.contextPath}/instructor/lecture/save">
            <input type="hidden" name="courseId" value="${course.id}">
            <c:if test="${not empty lecture}">
                <input type="hidden" name="id" value="${lecture.id}">
            </c:if>
            <div class="mb-3">
                <label class="form-label">Lecture Title</label>
                <input type="text" name="title" class="form-control" value="<c:out value='${lecture.title}'/>" required>
            </div>
            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label">Order Index</label>
                    <input type="number" name="orderIndex" class="form-control" min="1" value="${not empty lecture ? lecture.orderIndex : nextOrder}" required>
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Duration (Minutes)</label>
                    <input type="number" name="durationMinutes" class="form-control" min="1" value="${not empty lecture ? lecture.durationMinutes : 15}" required>
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label">Embed Video URL (YouTube embed URL, optional)</label>
                <input type="url" name="videoUrl" class="form-control" value="<c:out value='${lecture.videoUrl}'/>" placeholder="https://www.youtube.com/embed/...">
            </div>
            <div class="mb-3">
                <label class="form-label">Lecture Notes / Content</label>
                <textarea name="content" class="form-control" rows="5" required><c:out value="${lecture.content}"/></textarea>
            </div>
            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary">Save Lecture</button>
                <a href="${pageContext.request.contextPath}/instructor/lectures?courseId=${course.id}" class="btn btn-outline-secondary">Cancel</a>
            </div>
        </form>
    </div>
</div>

<%@ include file="../includes/footer.jsp" %>
