<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    request.setAttribute("currentUser", user);
    
    // Get organizer ID from request parameter
    String userIdParam = request.getParameter("id");
    com.diza.model.User organizer = null;
    com.diza.model.OrganizerProfile orgProfile = null;
    if (userIdParam != null && !userIdParam.isEmpty()) {
        try {
            int userId = Integer.parseInt(userIdParam);
            com.diza.dao.UserDAO userDAO = new com.diza.dao.UserDAO();
            organizer = userDAO.getUserById(userId);
            if (organizer == null || !"organizer".equals(organizer.getRole())) {
                response.sendRedirect("manage-organizers.jsp?error=notfound");
                return;
            }
            request.setAttribute("organizer", organizer);
            
            // Get organizer profile
            com.diza.dao.OrganizerDAO orgDAO = new com.diza.dao.OrganizerDAO();
            orgProfile = orgDAO.getProfileByUserId(userId);
            request.setAttribute("orgProfile", orgProfile);
            
            // Get event count
            com.diza.dao.EventDAO eventDAO = new com.diza.dao.EventDAO();
            java.util.List<com.diza.model.Event> events = eventDAO.getEventsByOrganizer(userId);
            request.setAttribute("eventCount", events != null ? events.size() : 0);
        } catch (NumberFormatException e) {
            response.sendRedirect("manage-organizers.jsp?error=invalid");
            return;
        }
    } else {
        response.sendRedirect("manage-organizers.jsp?error=nouser");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Organizer Details</title>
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
                <li class="active"><a href="manage-organizers.jsp"><i class="fas fa-briefcase"></i> Manage Organizers</a></li>
                <li><a href="manage-events.jsp"><i class="fas fa-calendar-alt"></i> Manage Events</a></li>
                <li class="menu-header">System</li>
                <li><a href="manage-admins.jsp"><i class="fas fa-user-shield"></i> Manage Admins</a></li>
            </ul>
        </aside>

        <main class="main-content">
            <header class="top-bar">
                <div class="page-title"><h1>Organizer Details</h1></div>
            </header>

            <div class="content-padding">
                <div class="card card-padded">
                    <div class="card-header">
                        <h3>Profile Overview</h3>
                        <a href="manage-organizers.jsp" class="btn-cancel" style="font-size:12px;">&larr; Back to List</a>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">User ID</div>
                            <div class="view-value">#ORG-${organizer.id}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Account Status</div>
                            <div class="view-value"><span class="status ${organizer.status == 'active' ? 'active' : 'banned'}">${organizer.status}</span></div>
                        </div>
                    </div>

                    <div class="form-section-title" style="margin-top: 10px; margin-bottom: 20px; border-bottom: 1px solid #eee; padding-bottom: 5px;">Personal Info</div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">First Name</div>
                            <div class="view-value">${organizer.firstName}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Last Name</div>
                            <div class="view-value">${organizer.lastName}</div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">Username</div>
                            <div class="view-value">${organizer.username}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Email</div>
                            <div class="view-value">${organizer.email}</div>
                        </div>
                    </div>

                    <div class="form-section-title" style="margin-top: 10px; margin-bottom: 20px; border-bottom: 1px solid #eee; padding-bottom: 5px;">Organization Info</div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">Company Name</div>
                            <div class="view-value">${not empty orgProfile.companyName ? orgProfile.companyName : 'Not set'}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Business Phone</div>
                            <div class="view-value">${not empty orgProfile.businessPhone ? orgProfile.businessPhone : 'Not set'}</div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">Business Email</div>
                            <div class="view-value">${not empty orgProfile.businessEmail ? orgProfile.businessEmail : 'Not set'}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Website</div>
                            <div class="view-value">
                                <c:choose>
                                    <c:when test="${not empty orgProfile.websiteUrl}">
                                        <a href="${orgProfile.websiteUrl}" target="_blank" style="color:#3498db;">${orgProfile.websiteUrl}</a>
                                    </c:when>
                                    <c:otherwise>Not set</c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>

                    <div class="form-group">
                        <div class="view-label">About Description</div>
                        <div class="view-value">${not empty orgProfile.aboutDescription ? orgProfile.aboutDescription : 'Not set'}</div>
                    </div>

                    <div class="form-group">
                        <div class="view-label">Performance</div>
                        <div class="view-value">
                            <span class="stat-badge"><i class="fas fa-calendar-check"></i> ${eventCount} Event${eventCount != 1 ? 's' : ''} Created</span>
                        </div>
                    </div>

                    <div class="form-actions">
                        <a href="manage-organizers-edit.jsp?id=${organizer.id}" class="btn-primary">
                            <i class="fas fa-pen"></i> Edit Organizer
                        </a>
                    </div>

                </div>
            </div>
        </main>
    </div>
</body>
</html>