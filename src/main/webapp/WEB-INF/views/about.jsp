<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="About" scope="request"/>
<%@ include file="includes/header.jsp" %>

<div class="container my-5">
    <div class="card shadow-sm p-5">
        <h1 class="h2 fw-bold mb-3">About LearnSphere </h1>
        <p class="lead text-muted"> LearnSphere is an online learning platform built to make quality education accessible, flexible, and engaging. Whether you want to learn a new skill, advance your career, or share your knowledge as an instructor, LearnSphere brings everything together in one place.Our goal is to break barriers in education by providing a reliable, distraction-free platform where anyone can learn new skills and achieve their career goals.</p>
        <hr>
        <div class="row g-4 mt-2">
            <div class="col-md-4">
                <h5 class="fw-bold"><i class="bi bi-diagram-3 text-primary me-2"></i>Quality Courses: </h5>
                <p class="text-muted small">Explore structured, easy-to-follow video courses designed by experienced instructors across multiple categories.</p>
            </div>
            <div class="col-md-4">
                <h5 class="fw-bold"><i class="bi bi-shield-lock text-primary me-2"></i>Learn at Your Own Pace: </h5>
                <p class="text-muted small">Enroll in courses anytime, watch lectures at your convenience, and resume right where you left off.</p>
            </div>
            <div class="col-md-4">
                <h5 class="fw-bold"><i class="bi bi-award text-primary me-2"></i>Track Progress & Earn Certificates:</h5>
                <p class="text-muted small">Monitor your learning progress automatically and download verified certificates upon completing 100% of a course.</p>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
