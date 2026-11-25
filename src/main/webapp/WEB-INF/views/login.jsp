<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Sign In" scope="request"/>
<%@ include file="includes/header.jsp" %>

<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card shadow-sm p-4">
                <h2 class="h4 fw-bold text-center mb-4">Sign In to LearnSphere</h2>

                <c:if test="${not empty param.msg}">
                    <div class="alert alert-info py-2"><c:out value="${param.msg}"/></div>
                </c:if>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger py-2"><c:out value="${error}"/></div>
                </c:if>

                <form method="post" action="${pageContext.request.contextPath}/login">
                    <div class="mb-3">
                        <label class="form-label">Email Address</label>
                        <input id="loginEmail" type="email" name="email" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Password</label>
                        <input id="loginPassword" type="password" name="password" class="form-control" required>
                    </div>
                    <div class="text-end mb-3">
    					<a href="${pageContext.request.contextPath}/forgot-password" class="small text-decoration-none">Forgot Password?</a>
					</div>
                    <button type="submit" class="btn btn-primary w-100">Sign In</button>
                </form>

                <div class="text-center mt-3 small">
                    Don't have an account? <a href="${pageContext.request.contextPath}/register">Register here</a>
                </div>

        
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
