<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    request.setAttribute("currentUser", user);
    
    // Get admin ID from request parameter
    String userIdParam = request.getParameter("id");
    com.diza.model.User admin = null;
    if (userIdParam != null && !userIdParam.isEmpty()) {
        try {
            int userId = Integer.parseInt(userIdParam);
            com.diza.dao.UserDAO userDAO = new com.diza.dao.UserDAO();
            admin = userDAO.getUserById(userId);
            if (admin == null || !"admin".equals(admin.getRole())) {
                response.sendRedirect("manage-admins.jsp?error=notfound");
                return;
            }
            request.setAttribute("admin", admin);
        } catch (NumberFormatException e) {
            response.sendRedirect("manage-admins.jsp?error=invalid");
            return;
        }
    } else {
        response.sendRedirect("manage-admins.jsp?error=nouser");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Admin Details</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="styledashboard.css">
</head>
<body class="admin-theme">
    <div class="dashboard-container">
        
        <aside class="sidebar">
            <div class="brand">
                <img src="images/DIZAET_LogoWhite.png" alt="DIZAET Logo" class="brand-logo">
                <h2>EventApp <span class="badge">ADMIN</span></h2>
            </div>
            <ul class="nav-links">
                <li><a href="admin-dashboard.jsp"><i class="fas fa-home"></i> Dashboard</a></li>
                <li class="menu-header">User Management</li>
                <li><a href="manage-attendees.jsp"><i class="fas fa-user"></i> Manage Attendees</a></li>
                <li><a href="manage-organizers.jsp"><i class="fas fa-briefcase"></i> Manage Organizers</a></li>
                <li><a href="manage-events.jsp"><i class="fas fa-calendar-alt"></i> Manage Events</a></li>
                <li class="menu-header">System</li>
                <li class="active"><a href="manage-admins.jsp"><i class="fas fa-user-shield"></i> Manage Admins</a></li>
            </ul>
        </aside>

        <main class="main-content">
            <header class="top-bar">
                <div class="page-title"><h1>Admin Details</h1></div>
            </header>

            <div class="content-padding">
                <div class="card card-padded">
                    <div class="card-header">
                        <h3>Profile Overview</h3>
                        <a href="manage-admins.jsp" class="btn-cancel" style="font-size:12px;">&larr; Back to List</a>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">Admin ID</div>
                            <div class="view-value">#ADM-${admin.id}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">First Name</div>
                            <div class="view-value">${admin.firstName}</div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">Last Name</div>
                            <div class="view-value">${admin.lastName}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Username</div>
                            <div class="view-value">${admin.username}</div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">Email Address</div>
                            <div class="view-value">${admin.email}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Phone Number</div>
                            <div class="view-value">${not empty admin.phoneNumber ? admin.phoneNumber : 'N/A'}</div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">Gender</div>
                            <div class="view-value">${not empty admin.gender ? admin.gender : 'N/A'}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Address</div>
                            <div class="view-value">${not empty admin.address ? admin.address : 'N/A'}</div>
                        </div>
                    </div>

                    <div class="form-group">
                        <div class="view-label">Status</div>
                        <div class="view-value"><span class="status ${admin.status == 'active' ? 'active' : 'banned'}">${admin.status}</span></div>
                    </div>

                    <div class="form-actions">
                        <a href="manage-admins-edit.jsp?id=${admin.id}" class="btn-primary">
                            <i class="fas fa-pen"></i> Edit Admin
                        </a>
                    </div>

                </div>
            </div>
        </main>
    </div>
</body>
</html>