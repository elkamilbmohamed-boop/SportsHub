<%-- Author: Mohamed Elkamil --%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@include file="header.jsp" %>

    <main>
        <section>
            <h2>Registration Confirmed!</h2>
            <p>Welcome to Sports Hub, ${name}! Thanks for signing up.</p>

            <p><strong>Email:</strong> ${email}</p>
            <p><strong>Favorite Team:</strong> ${favoriteTeam}</p>
            <p><strong>Experience Level:</strong> ${experience}</p>

            <p><strong>Notifications:</strong>
                <c:choose>
                    <c:when test="${not empty notify}">
                        <c:forEach var="n" items="${notify}">${n} </c:forEach>
                    </c:when>
                    <c:otherwise>None selected</c:otherwise>
                </c:choose>
            </p>

            <p><strong>Preferred Content:</strong>
                <c:choose>
                    <c:when test="${not empty content}">
                        <c:forEach var="c" items="${content}">${c} </c:forEach>
                    </c:when>
                    <c:otherwise>None selected</c:otherwise>
                </c:choose>
            </p>

            <br><a href="index.jsp">Go Back</a>
        </section>
    </main>

<%@include file="footer.jsp" %>its s