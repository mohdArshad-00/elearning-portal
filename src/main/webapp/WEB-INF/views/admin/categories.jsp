<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Manage Categories" scope="request"/>
<%@ include file="../includes/header.jsp" %>

<div class="container my-5">
    <h1 class="h3 fw-bold mb-4">Course Categories</h1>

    <div class="row g-4">
        <div class="col-md-4">
            <div class="card shadow-sm p-4">
                <h5 class="fw-bold mb-3">Add New Category</h5>
                <form method="post" action="${pageContext.request.contextPath}/admin/category/save">
                    <div class="mb-3">
                        <label class="form-label">Category Name</label>
                        <input type="text" name="name" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Description</label>
                        <textarea name="description" class="form-control" rows="3"></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary w-100">Add Category</button>
                </form>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="table-responsive">
                    <table class="table table-hover mb-0 align-middle">
                        <thead class="table-light">
                        <tr><th>Name</th><th>Description</th><th>Courses</th><th>Action</th></tr>
                        </thead>
                        <tbody>
                        <c:forEach var="cat" items="${categories}">
                            <tr>
                                <td class="fw-semibold"><c:out value="${cat.name}"/></td>
                                <td class="small text-muted"><c:out value="${cat.description}"/></td>
                                <td>${cat.courseCount}</td>
                                <td>
                                    <form method="post" action="${pageContext.request.contextPath}/admin/category/delete" class="confirm-delete">
                                        <input type="hidden" name="id" value="${cat.id}">
                                        <button type="submit" class="btn btn-sm btn-outline-danger" ${cat.courseCount > 0 ? 'disabled title="Category has courses"' : ''}>Delete</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="../includes/footer.jsp" %>
