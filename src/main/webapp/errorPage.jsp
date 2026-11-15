<%-- Author: Mohamed Elkamil --%>
<%@page isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@include file="header.jsp" %>

    <main>
        <section>
            <h2>Oops! Something went wrong.</h2>

            <c:choose>
                <c:when test="${pageContext.errorData.statusCode == 404}">
                    <p>Sorry, we couldn't find that page. It may have been moved,
                        or the web address might be typed wrong.</p>
                </c:when>
                <c:when test="${pageContext.errorData.statusCode == 405}">
                    <p>That page can't be opened this way. Please use the
                        fan sign-up form on the home page.</p>
                </c:when>
                <c:otherwise>
                    <p>Something went wrong on our end. Please try again in
                        a few minutes.</p>
                </c:otherwise>
            </c:choose>

            <p><strong>Error code:</strong> ${pageContext.errorData.statusCode}</p>

            <br><a href="index.jsp">Back to Sports Hub</a>
        </section>
    </main>

<%@include file="footer.jsp" %>