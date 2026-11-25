<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Manage All Courses" scope="request"/>
<%@ include file="../includes/header.jsp" %>

<div class="container my-5">
    <h1 class="h3 fw-bold mb-4">All Platform Courses</h1>
    <div class="card shadow-sm">
        <div class="table-responsive">
            <table class="table table-hover mb-0 align-middle">
                <thead class="table-light">
                <tr><th>Title</th><th>Instructor</th><th>Category</th><th>Lectures</th><th>Enrolled</th><th>Status</th><th>Actions</th></tr>
                </thead>
                <tbody>
                <c:forEach var="c" items="${courses}">
                    <tr>
                        <td class="fw-semibold"><c:out value="${c.title}"/></td>
                        <td><c:out value="${c.instructorName}"/></td>
                        <td><c:out value="${c.categoryName}"/></td>
                        <td>${c.lectureCount}</td>
                        <td>${c.enrolledCount}</td>
                        <td><span class="badge ${c.published ? 'bg-success' : 'bg-secondary'}">${c.published ? 'Published' : 'Draft'}</span></td>
                        <td class="d-flex gap-1">
                            <form method="post" action="${pageContext.request.contextPath}/admin/course/toggle-status">
                                <input type="hidden" name="id" value="${c.id}">
                                <button type="submit" class="btn btn-sm btn-outline-warning">${c.published ? 'Unpublish' : 'Publish'}</button>
                            </form>
                            <form method="post" action="${pageContext.request.contextPath}/admin/course/delete" class="confirm-delete">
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
