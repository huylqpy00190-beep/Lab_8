<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String lang = (String) session.getAttribute("lang");
    if (lang == null) lang = "en";
%>
<fmt:setLocale value="<%= lang %>" />
<fmt:setBundle basename="i18n.global" var="global" />

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><fmt:message key="site.title" bundle="${global}" /></title>
</head>
<body>
    <header>
        <h1><fmt:message key="site.title" bundle="${global}" /></h1>
    </header>

    <nav>
        <c:url value="/home" var="path" />
        <a href="${path}/index"><fmt:message key="nav.home" bundle="${global}" /></a> |
        <a href="${path}/about"><fmt:message key="nav.about" bundle="${global}" /></a> |
        <a href="${path}/contact"><fmt:message key="nav.contact" bundle="${global}" /></a>
        <br>
        <a href="${pageContext.request.requestURI}?lang=en">English</a> |
        <a href="${pageContext.request.requestURI}?lang=vi">Tiếng Việt</a>
        <hr>
    </nav>

    <main>
        <jsp:include page="${view}" />
    </main>

    <footer>
        <hr>
        <fmt:message key="footer" bundle="${global}" />
    </footer>
</body>
</html>
