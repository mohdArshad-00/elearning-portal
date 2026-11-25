<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Certificate of Completion" scope="request"/>
<%@ include file="../includes/header.jsp" %>

<div class="container my-5">
    <div class="d-flex justify-content-between mb-3 no-print">
        <a href="${pageContext.request.contextPath}/student/certificates" class="btn btn-outline-secondary btn-sm">&larr; Back to Certificates</a>
        <button onclick="window.print()" class="btn btn-primary btn-sm"><i class="bi bi-printer me-1"></i>Print / Save PDF</button>
    </div>

    <div class="certificate-frame shadow text-center">
        <div class="text-uppercase tracking-wide text-primary fw-bold mb-2">LearnSphere E-Learning Portal</div>
        <h1 class="display-5 fw-bold mb-4">Certificate of Completion</h1>
        <p class="lead text-muted">This is to certify that</p>
        <h2 class="display-6 fw-bold text-dark my-3"><c:out value="${certificate.studentName}"/></h2>
        <p class="lead text-muted">has successfully completed all requirements for the course</p>
        <h3 class="fw-bold text-primary my-3"><c:out value="${certificate.courseTitle}"/></h3>
        <p class="text-muted">Instructed by <strong><c:out value="${certificate.instructorName}"/></strong></p>

        <div class="row mt-5 pt-4 border-top">
            <div class="col-md-6 text-md-start">
                <small class="text-muted d-block">Date of Issue</small>
                <strong><fmt:formatDate value="${certificate.issuedAt}" pattern="dd MMMM yyyy"/></strong>
            </div>
            <div class="col-md-6 text-md-end">
                <small class="text-muted d-block">Certificate Verification Code</small>
                <code><c:out value="${certificate.certificateCode}"/></code>
            </div>
        </div>
    </div>
</div>

<%@ include file="../includes/footer.jsp" %>
