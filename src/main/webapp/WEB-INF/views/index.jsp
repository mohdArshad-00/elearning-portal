<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Home" scope="request"/>
<%@ include file="includes/header.jsp" %>

<section class="hero-section">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-7">
                <span class="badge bg-warning text-dark mb-3">Learn Anytime, Anywhere</span>
                <h1 class="display-5 fw-bold mb-3">Learn New Skills, Build Your Future</h1>
                <p class="lead mb-4">Explore structured courses taught by experienced instructors. Learn at your own pace, Track your progress lecture-by-lecture and earn verified certificates.</p>
                <div class="d-flex gap-3 flex-wrap">
                    <a href="${pageContext.request.contextPath}/courses" class="btn btn-light btn-lg fw-semibold">Explore Courses</a>
                    <c:if test="${empty sessionScope.currentUser}">
                        <a href="${pageContext.request.contextPath}/register" class="btn btn-outline-light btn-lg">Create Free Account</a>
                    </c:if>
                </div>
            </div>
            <div class="col-lg-5 mt-4 mt-lg-0">
                <div class="row g-3 text-dark">
                    <div class="col-6">
                        <div class="card p-3 text-center shadow-sm">
                            <h2 class="fw-bold text-primary mb-0">${totalCourses}</h2>
                            <small class="text-muted">Active Courses</small>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="card p-3 text-center shadow-sm">
                            <h2 class="fw-bold text-primary mb-0">${totalStudents}</h2>
                            <small class="text-muted">Students</small>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="card p-3 text-center shadow-sm">
                            <h2 class="fw-bold text-primary mb-0">${totalInstructors}</h2>
                            <small class="text-muted">Instructors</small>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="card p-3 text-center shadow-sm">
                            <h2 class="fw-bold text-primary mb-0">${totalEnrollments}</h2>
                            <small class="text-muted">Enrollments</small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="container my-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="h3 fw-bold mb-0">Industry-ready IT Courses </h2>
        <a href="${pageContext.request.contextPath}/courses" class="btn btn-outline-primary btn-sm">View All</a>
    </div>
    <div class="row g-4">
        <c:forEach var="course" items="${featuredCourses}">
            <div class="col-md-6 col-lg-4">
                <div class="card h-100 course-card">
                    <img src="${course.thumbnailUrl}" class="card-img-top course-thumb" alt="${course.title}">
                    <div class="card-body d-flex flex-column">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="badge bg-primary-subtle text-primary">${course.categoryName}</span>
                            <span class="badge bg-secondary-subtle text-secondary">${course.level}</span>
                        </div>
                        <h5 class="card-title"><c:out value="${course.title}"/></h5>
                        <p class="card-text text-muted small flex-grow-1">
                            <c:out value="${course.description}"/>
                        </p>
                        <div class="small text-muted mb-3">
                            <i class="bi bi-person me-1"></i><c:out value="${course.instructorName}"/> &bull;
                            <i class="bi bi-play-circle ms-2 me-1"></i>${course.lectureCount} lectures
                        </div>
                        <a href="${pageContext.request.contextPath}/course-details?id=${course.id}" class="btn btn-primary w-100">View Details</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</section>

<section class="bg-white py-5 border-top">
    <div class="container">
        <h2 class="h4 fw-bold mb-4">Browse by Category</h2>
        <div class="row g-3">
            <c:forEach var="cat" items="${categories}">
                <div class="col-md-3">
                    <a href="${pageContext.request.contextPath}/courses?category=${cat.id}" class="text-decoration-none">
                        <div class="card p-3 h-100 course-card">
                            <h6 class="fw-bold text-dark mb-1"><c:out value="${cat.name}"/></h6>
                            <small class="text-muted">${cat.courseCount} course(s)</small>
                        </div>
                    </a>
                </div>
            </c:forEach>
        </div>
    </div>
</section>

<%@ include file="includes/footer.jsp" %>
