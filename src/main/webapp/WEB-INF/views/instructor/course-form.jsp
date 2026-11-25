<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="${not empty course ? 'Edit Course' : 'Create Course'}" scope="request"/>
<%@ include file="../includes/header.jsp" %>

<div class="container my-5" style="max-width: 760px;">
    <h1 class="h3 fw-bold mb-4">${not empty course ? 'Edit Course' : 'Create New Course'}</h1>
    <div class="card shadow-sm p-4">
        <form method="post" action="${pageContext.request.contextPath}/instructor/course/save">
            <c:if test="${not empty course}">
                <input type="hidden" name="id" value="${course.id}">
            </c:if>
            <div class="mb-3">
                <label class="form-label">Course Title</label>
                <input type="text" name="title" class="form-control" value="<c:out value='${course.title}'/>" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Description</label>
                <textarea name="description" class="form-control" rows="4" required><c:out value="${course.description}"/></textarea>
            </div>
            <div class="row">
                <div class="col-md-4 mb-3">
                    <label class="form-label">Category</label>
                    <select name="categoryId" class="form-select" required>
                        <c:forEach var="cat" items="${categories}">
                            <option value="${cat.id}" ${course.categoryId == cat.id ? 'selected' : ''}>
                                <c:out value="${cat.name}"/>
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-4 mb-3">
                    <label class="form-label">Difficulty Level</label>
                    <select name="level" class="form-select">
                        <option value="Beginner" ${course.level == 'Beginner' ? 'selected' : ''}>Beginner</option>
                        <option value="Intermediate" ${course.level == 'Intermediate' ? 'selected' : ''}>Intermediate</option>
                        <option value="Advanced" ${course.level == 'Advanced' ? 'selected' : ''}>Advanced</option>
                    </select>
                </div>
                <div class="col-md-4 mb-3">
                    <label class="form-label">Duration (Hours)</label>
                    <input type="number" name="durationHours" class="form-control" min="1" value="${not empty course ? course.durationHours : 5}" required>
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label">Thumbnail Image URL (Optional)</label>
                <input type="url" name="thumbnailUrl" class="form-control" value="<c:out value='${course.thumbnailUrl}'/>" placeholder="https://...">
            </div>
            <div class="form-check mb-4">
                <input type="checkbox" class="form-check-input" id="pubCheck" name="published" ${empty course || course.published ? 'checked' : ''}>
                <label class="form-check-label" for="pubCheck">Publish course immediately</label>
            </div>
            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary">Save Course</button>
                <a href="${pageContext.request.contextPath}/instructor/courses" class="btn btn-outline-secondary">Cancel</a>
            </div>
        </form>
    </div>
</div>

<%@ include file="../includes/footer.jsp" %>
