<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Error" scope="request"/>
<%@ include file="includes/header.jsp" %>

<div class="container my-5 text-center">
    <div class="card shadow-sm p-5 mx-auto" style="max-width: 560px;">
        <h1 class="display-3 fw-bold text-danger">
            <c:out value="${not empty errorCode ? errorCode : requestScope['jakarta.servlet.error.status_code']}"/>
        </h1>
        <h4 class="mb-3">Oops! Something went wrong.</h4>
        <p class="text-muted">
            <c:out value="${not empty errorMessage ? errorMessage : 'The page you requested could not be displayed or you do not have permission to access it.'}"/>
        </p>
        <div class="mt-3">
            <a href="${pageContext.request.contextPath}/home" class="btn btn-primary">Return Home</a>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
