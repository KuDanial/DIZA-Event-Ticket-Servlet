<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    request.setAttribute("currentUser", user);
    
    // Get user ID from request parameter
    String userIdParam = request.getParameter("id");
    com.diza.model.User attendee = null;
    if (userIdParam != null && !userIdParam.isEmpty()) {
        try {
            int userId = Integer.parseInt(userIdParam);
            com.diza.dao.UserDAO userDAO = new com.diza.dao.UserDAO();
            attendee = userDAO.getUserById(userId);
            if (attendee == null || !"attendee".equals(attendee.getRole())) {
                response.sendRedirect("manage-attendees.jsp?error=notfound");
                return;
            }
            request.setAttribute("attendee", attendee);
            
            // Get booking count
            com.diza.dao.BookingDAO bookingDAO = new com.diza.dao.BookingDAO();
            java.util.List<com.diza.model.Booking> bookings = bookingDAO.getBookingsByUser(userId);
            request.setAttribute("bookingCount", bookings != null ? bookings.size() : 0);
        } catch (NumberFormatException e) {
            response.sendRedirect("manage-attendees.jsp?error=invalid");
            return;
        }
    } else {
        response.sendRedirect("manage-attendees.jsp?error=nouser");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Attendee Details</title>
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
                <li class="active"><a href="manage-attendees.jsp"><i class="fas fa-user"></i> Manage Attendees</a></li>
                <li><a href="manage-organizers.jsp"><i class="fas fa-briefcase"></i> Manage Organizers</a></li>
                <li><a href="manage-events.jsp"><i class="fas fa-calendar-alt"></i> Manage Events</a></li>
                <li class="menu-header">System</li>
                <li><a href="manage-admins.jsp"><i class="fas fa-user-shield"></i> Manage Admins</a></li>
            </ul>
        </aside>

        <main class="main-content">
            <header class="top-bar">
                <div class="page-title"><h1>Attendee Details</h1></div>
            </header>

            <div class="content-padding">
                <div class="card card-padded">
                    <div class="card-header">
                        <h3>Profile Overview</h3>
                        <a href="manage-attendees.jsp" class="btn-cancel" style="font-size:12px;">&larr; Back to List</a>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">User ID</div>
                            <div class="view-value">#ATT-${attendee.id}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Account Status</div>
                            <div class="view-value"><span class="status ${attendee.status == 'active' ? 'active' : 'banned'}">${attendee.status}</span></div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">First Name</div>
                            <div class="view-value">${attendee.firstName}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Last Name</div>
                            <div class="view-value">${attendee.lastName}</div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">Email Address</div>
                            <div class="view-value">${attendee.email}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Phone</div>
                            <div class="view-value">${not empty attendee.phoneNumber ? attendee.phoneNumber : 'Not provided'}</div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">Username</div>
                            <div class="view-value">${attendee.username}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Gender</div>
                            <div class="view-value">${not empty attendee.gender ? attendee.gender : 'Not specified'}</div>
                        </div>
                    </div>

                    <div class="form-group">
                        <div class="view-label">Registered Address</div>
                        <div class="view-value">${not empty attendee.address ? attendee.address : 'Not provided'}</div>
                    </div>

                    <div class="form-group">
                        <div class="view-label">Activity Stats</div>
                        <div class="view-value">
                            <span class="stat-badge"><i class="fas fa-ticket-alt"></i> ${bookingCount} Ticket${bookingCount != 1 ? 's' : ''} Bought</span>
                        </div>
                    </div>

                    <div class="form-actions">
                        <a href="manage-attendees-edit.jsp?id=${attendee.id}" class="btn-primary">
                            <i class="fas fa-pen"></i> Edit Attendee
                        </a>
                    </div>

                </div>
            </div>
        </main>
    </div>
</body>
</html>