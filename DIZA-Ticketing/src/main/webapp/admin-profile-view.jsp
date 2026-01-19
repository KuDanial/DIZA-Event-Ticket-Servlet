<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    request.setAttribute("currentUser", user);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - Admin</title>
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
                <li><a href="manage-admins.jsp"><i class="fas fa-user-shield"></i> Manage Admins</a></li>
            </ul>
        </aside>

        <main class="main-content">
            <header class="top-bar">
                <div class="page-title"><h1>My Profile</h1></div>
            </header>

            <div class="content-padding">
                <div class="profile-container">
                    
                    <div class="card profile-card card-padded">
                        <div class="profile-img-container">
                            <img src="images/stockPFP.png" alt="Admin Avatar">
                        </div>
                        <h2>${currentUser.firstName} ${currentUser.lastName}</h2>
                        <p class="role-text">System Administrator</p>
                        <p class="email-text">${currentUser.email}</p>
                    </div>

                    <div class="card card-padded">
                        <div class="card-header">
                            <h3>Personal Information</h3>
                            <a href="admin-profile-edit.jsp" class="btn-primary" style="font-size:12px;">
                                <i class="fas fa-pen"></i> Edit Profile
                            </a>
                        </div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <div class="view-label">First Name</div>
                                <div class="view-value">${currentUser.firstName}</div>
                            </div>
                            <div class="form-group">
                                <div class="view-label">Last Name</div>
                                <div class="view-value">${currentUser.lastName}</div>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <div class="view-label">Username</div>
                                <div class="view-value">${currentUser.username}</div>
                            </div>
                            <div class="form-group">
                                <div class="view-label">Gender</div>
                                <div class="view-value">${not empty currentUser.gender ? currentUser.gender : 'Not specified'}</div>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <div class="view-label">Email Address</div>
                                <div class="view-value">${currentUser.email}</div>
                            </div>
                            <div class="form-group">
                                <div class="view-label">Phone Number</div>
                                <div class="view-value">${not empty currentUser.phoneNumber ? currentUser.phoneNumber : 'Not specified'}</div>
                            </div>
                        </div>

                        <div class="form-group">
                            <div class="view-label">Address</div>
                            <div class="view-value">${not empty currentUser.address ? currentUser.address : 'Not specified'}</div>
                        </div>

                        <div class="form-group">
                            <div class="view-label">Role Level</div>
                            <div class="view-value"><span class="role-badge super">Super Admin</span></div>
                        </div>

                    </div>

                </div>
            </div>
        </main>
    </div>
</body>
</html>