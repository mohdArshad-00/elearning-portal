<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Manage Users" scope="request"/>
<%@ include file="../includes/header.jsp" %>

<div class="container my-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1 class="h3 fw-bold mb-0">User Management</h1>
        <div class="btn-group">
            <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-sm ${empty selectedRole ? 'btn-primary' : 'btn-outline-primary'}">All</a>
            <a href="${pageContext.request.contextPath}/admin/users?role=STUDENT" class="btn btn-sm ${selectedRole == 'STUDENT' ? 'btn-primary' : 'btn-outline-primary'}">Students</a>
            <a href="${pageContext.request.contextPath}/admin/users?role=INSTRUCTOR" class="btn btn-sm ${selectedRole == 'INSTRUCTOR' ? 'btn-primary' : 'btn-outline-primary'}">Instructors</a>
            <a href="${pageContext.request.contextPath}/admin/users?role=ADMIN" class="btn btn-sm ${selectedRole == 'ADMIN' ? 'btn-primary' : 'btn-outline-primary'}">Admins</a>
        </div>
    </div>

    <div class="card shadow-sm">
        <div class="table-responsive">
            <table class="table table-hover mb-0 align-middle">
                <thead class="table-light">
                <tr><th>ID</th><th>Name</th><th>Email</th><th>Role</th><th>Status</th><th>Actions</th></tr>
                </thead>
                <tbody>
                <c:forEach var="u" items="${users}">
                    <tr>
                        <td>#${u.id}</td>
                        <td class="fw-semibold"><c:out value="${u.fullName}"/></td>
                        <td><c:out value="${u.email}"/></td>
                        <td><span class="badge bg-info text-dark">${u.role}</span></td>
                        <td><span class="badge ${u.active ? 'bg-success' : 'bg-danger'}">${u.active ? 'Active' : 'Inactive'}</span></td>
                        <td class="d-flex gap-1">
                            <c:if test="${u.role != 'ADMIN'}">
                                <form method="post" action="${pageContext.request.contextPath}/admin/user/toggle-status">
                                    <input type="hidden" name="id" value="${u.id}">
                                    <button type="submit" class="btn btn-sm btn-outline-warning">${u.active ? 'Deactivate' : 'Activate'}</button>
                                </form>
                                <form method="post" action="${pageContext.request.contextPath}/admin/user/delete" class="confirm-delete">
                                    <input type="hidden" name="id" value="${u.id}">
                                    <button type="submit" class="btn btn-sm btn-outline-danger">Delete</button>
                                </form>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@ include file="../includes/footer.jsp" %>
