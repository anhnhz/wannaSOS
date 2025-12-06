<%-- dashboard.jsp --%>
<jsp:useBean id="user" scope="session" type="org.chall.simpleapp.model.User"/>
<%@ page import="org.chall.simpleapp.model.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Simple CMS</title>
    <link rel="stylesheet" href="/static/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>
    <header>
        <h1>Simple CMS</h1>
        <nav>
            <a href="home.jsp">Home</a>
            <a href="dashboard.jsp" class="active">Dashboard</a>
            <a href="${pageContext.request.contextPath}/saml/logout">Logout</a>
        </nav>
    </header>

    <div class="container">
        <div class="welcome-message">
            <h2>Welcome back, <%= user.getUsername() %>!</h2>
            <p>Here's an overview of your content management dashboard.</p>
        </div>

        <div class="dashboard">
            <div class="dashboard-card card-1">
                <div class="icon"><i class="fas fa-file-alt"></i></div>
                <h3>Manage Pages</h3>
                <p>Edit, create, or delete site pages.</p>
            </div>
            <div class="dashboard-card card-2">
                <div class="icon"><i class="fas fa-users"></i></div>
                <h3>User Roles</h3>
                <p>View and manage user permissions.</p>
            </div>
            <div class="dashboard-card card-3">
                <div class="icon"><i class="fas fa-blog"></i></div>
                <h3>Blog Posts</h3>
                <p>Write and publish new articles.</p>
            </div>
            <div class="dashboard-card card-4">
                <div class="icon"><i class="fas fa-cogs"></i></div>
                <h3>Settings</h3>
                <p>Configure your site settings.</p>
            </div>
        </div>
    </div>

    <footer>
        <p>&copy; 2025 Simple CMS. All Rights Reserved.</p>
    </footer>

</body>
</html>
