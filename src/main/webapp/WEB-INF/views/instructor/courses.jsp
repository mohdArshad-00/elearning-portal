<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Manage My Courses" scope="request"/>
<%@ include file="../includes/header.jsp" %>

<div class="container my-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1 class="h3 fw-bold mb-0">My Courses</h1>
        <a href="${pageContext.request.contextPath}/instructor/course/new" class="btn btn-primary">+ New Course</a>
    </div>

    <div class="card shadow-sm">
        <div class="table-responsive">
            <table class="table table-hover mb-0 align-middle">
                <thead class="table-light">
                <tr><th>Title</th><th>Category</th><th>Level</th><th>Lectures</th><th>Enrolled</th><th>Status</th><th>Actions</th></tr>
                </thead>
                <tbody>
                <c:forEach var="c" items="${courses}">
                    <tr>
                        <td class="fw-semibold"><c:out value="${c.title}"/></td>
                        <td><c:out value="${c.categoryName}"/></td>
                        <td>${c.level}</td>
                        <td>${c.lectureCount}</td>
                        <td>${c.enrolledCount}</td>
                        <td><span class="badge ${c.published ? 'bg-success' : 'bg-secondary'}">${c.published ? 'Published' : 'Draft'}</span></td>
                        <td class="d-flex gap-1 flex-wrap">
                            <a href="${pageContext.request.contextPath}/instructor/lectures?courseId=${c.id}" class="btn btn-sm btn-outline-primary">Lectures</a>
                            <a href="${pageContext.request.contextPath}/instructor/course/edit?id=${c.id}" class="btn btn-sm btn-outline-secondary">Edit</a>
                            <form method="post" action="${pageContext.request.contextPath}/instructor/course/toggle-status">
                                <input type="hidden" name="id" value="${c.id}">
                                <button type="submit" class="btn btn-sm btn-outline-warning">${c.published ? 'Unpublish' : 'Publish'}</button>
                            </form>
                            <form method="post" action="${pageContext.request.contextPath}/instructor/course/delete" class="confirm-delete">
                                <input type="hidden" name="id" value="${c.id}">
                                <button type="submit" class="btn btn-sm btn-outline-danger">Delete</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@ include file="../includes/footer.jsp" %>
