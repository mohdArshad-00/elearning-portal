<%@page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Course Catalog" scope="request"/>
<%@ include file="includes/header.jsp" %>

<div class="container my-5">
    <h1 class="h2 fw-bold mb-4">Course Catalog</h1>

    <form method="get" action="${pageContext.request.contextPath}/courses" class="card p-3 mb-4 shadow-sm">
        <div class="row g-3">
            <div class="col-md-5">
                <input type="text" name="q" class="form-control" placeholder="Search courses..." value="<c:out value='${searchQuery}'/>">
            </div>
            <div class="col-md-3">
                <select name="category" class="form-select">
                    <option value="">All Categories</option>
                    <c:forEach var="cat" items="${categories}">
                        <option value="${cat.id}" ${selectedCategory == cat.id ? 'selected' : ''}>
                            <c:out value="${cat.name}"/>
                        </option>
                    </c:forEach>
                </select>
            </div>
            <div class="col-md-2">
                <select name="level" class="form-select">
                    <option value="">All Levels</option>
                    <option value="Beginner" ${selectedLevel == 'Beginner' ? 'selected' : ''}>Beginner</option>
                    <option value="Intermediate" ${selectedLevel == 'Intermediate' ? 'selected' : ''}>Intermediate</option>
                    <option value="Advanced" ${selectedLevel == 'Advanced' ? 'selected' : ''}>Advanced</option>
                </select>
            </div>
            <div class="col-md-2 d-grid">
                <button type="submit" class="btn btn-primary"><i class="bi bi-search me-1"></i>Filter</button>
            </div>
        </div>
    </form>

    <c:if test="${empty courses}">
        <div class="alert alert-info">No published courses match your filter criteria.</div>
    </c:if>

    <div class="row g-4">
        <c:forEach var="course" items="${courses}">
            <div class="col-md-6 col-lg-4">
                <div class="card h-100 course-card">
                    <img src="${course.thumbnailUrl}" class="card-img-top course-thumb" alt="${course.title}">
                    <div class="card-body d-flex flex-column">
                        <div class="d-flex justify-content-between mb-2">
                            <span class="badge bg-primary-subtle text-primary">${course.categoryName}</span>
                            <span class="badge bg-secondary-subtle text-secondary">${course.level}</span>
                        </div>
                        <h5 class="card-title"><c:out value="${course.title}"/></h5>
                        <p class="card-text text-muted small flex-grow-1"><c:out value="${course.description}"/></p>
                        <div class="small text-muted mb-3">
                            <i class="bi bi-person me-1"></i><c:out value="${course.instructorName}"/> &bull;
                            <i class="bi bi-clock ms-1 me-1"></i>${course.durationHours}h &bull;
                            <i class="bi bi-people ms-1 me-1"></i>${course.enrolledCount} enrolled
                        </div>
                        <a href="${pageContext.request.contextPath}/course-details?id=${course.id}" class="btn btn-outline-primary w-100">View Course</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
