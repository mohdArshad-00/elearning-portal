<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="My Certificates" scope="request"/>
<%@ include file="../includes/header.jsp" %>

<div class="container my-5">
    <h1 class="h3 fw-bold mb-4">My Certificates</h1>

    <c:if test="${empty certificates}">
        <div class="alert alert-light border">
            Complete 100% of lectures in any enrolled course to automatically unlock your certificate!
        </div>
    </c:if>

    <div class="row g-4">
        <c:forEach var="cert" items="${certificates}">
            <div class="col-md-6">
                <div class="card shadow-sm border-primary h-100">
                    <div class="card-body d-flex justify-content-between align-items-center">
                        <div>
                            <span class="badge bg-success mb-2"><i class="bi bi-award me-1"></i>Verified Certificate</span>
                            <h5 class="fw-bold mb-1"><c:out value="${cert.courseTitle}"/></h5>
                            <div class="small text-muted">
                                Code: <code>${cert.certificateCode}</code> &bull;
                                Issued: <fmt:formatDate value="${cert.issuedAt}" pattern="dd MMM yyyy"/>
                            </div>
                        </div>
                        <a href="${pageContext.request.contextPath}/student/certificate/view?id=${cert.id}" class="btn btn-primary btn-sm">View / Print</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<%@ include file="../includes/footer.jsp" %>
