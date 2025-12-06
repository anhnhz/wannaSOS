<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Simple CMS</title>
    <link rel="stylesheet" href="/static/css/style.css">
</head>
<body>

    <header>
        <h1>Simple CMS</h1>
        <nav>
            <a href="home.jsp">Home</a>
            <a href="login.jsp" class="active">Login</a>
        </nav>
    </header>

    <div class="container">
        <div class="login-container">
            <div class="login-box">
                <h2>Member Login</h2>
                <%
                    String errorMessage = request.getParameter("error");
                    if (errorMessage != null && !errorMessage.isEmpty()) {
                %>
                <p style="color: red; margin-bottom: 1rem;"><%= errorMessage %></p>
                <%
                    }
                %>
                <p style="color: #6c757d; margin-bottom: 2rem;">Please log in using company's SSO.</p>
                <a href="${pageContext.request.contextPath}/saml" class="sso-button">Login with SSO</a>
            </div>
        </div>
    </div>

    <footer>
        <p>&copy; 2025 Simple CMS. All Rights Reserved.</p>
    </footer>

</body>
</html>
