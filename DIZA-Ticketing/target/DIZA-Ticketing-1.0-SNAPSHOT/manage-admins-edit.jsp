<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    request.setAttribute("currentUser", user);
    String userIdParam = request.getParameter("id");
    com.diza.model.User adminToEdit = null;
    if (userIdParam != null && !userIdParam.isEmpty()) {
        try {
            int userId = Integer.parseInt(userIdParam);
            com.diza.dao.UserDAO userDAO = new com.diza.dao.UserDAO();
            adminToEdit = userDAO.getUserById(userId);
            if (adminToEdit == null || !"admin".equals(adminToEdit.getRole())) {
                response.sendRedirect("manage-admins.jsp?error=notfound");
                return;
            }
            request.setAttribute("adminToEdit", adminToEdit);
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
    <title>Edit Admin</title>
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
                <div class="page-title"><h1>Edit Admin</h1></div>
            </header>

            <div class="content-padding">
                <div class="card card-padded">
                    <div class="card-header">
                        <h3>Update Information</h3>
                        <span class="optional-tag">ID: #ADM-002</span>
                    </div>
                    
                    <form action="ProfileServlet" method="POST" class="admin-form">
                        <input type="hidden" name="action" value="updateAdminProfile">
                        <div class="form-row">
                            <div class="form-group">
                                <label>First Name <span>*</span></label>
                                <input type="text" name="firstName" value="${adminToEdit.firstName}" class="form-input" required>
                            </div>
                            <div class="form-group">
                                <label>Last Name <span>*</span></label>
                                <input type="text" name="lastName" value="${adminToEdit.lastName}" class="form-input" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Username (Read Only)</label>
                                <input type="text" name="username" value="${adminToEdit.username}" class="form-input" readonly style="background:#f9f9f9; color:#777;">
                            </div>
                            <div class="form-group">
                                <label>Email Address <span>*</span></label>
                                <input type="email" name="email" value="${adminToEdit.email}" class="form-input" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Phone Number</label>
                                <input type="tel" name="phoneNumber" value="${adminToEdit.phoneNumber}" class="form-input">
                            </div>
                            <div class="form-group">
                                <label>Gender</label>
                                <select name="gender" class="form-select">
                                    <option value="" <c:if test="${empty adminToEdit.gender}">selected</c:if>>Select Gender</option>
                                    <option value="Male" <c:if test="${adminToEdit.gender == 'Male'}">selected</c:if>>Male</option>
                                    <option value="Female" <c:if test="${adminToEdit.gender == 'Female'}">selected</c:if>>Female</option>
                                    <option value="Other" <c:if test="${adminToEdit.gender == 'Other'}">selected</c:if>>Other</option>
                                </select>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Address</label>
                                <input type="text" name="address" value="${adminToEdit.address}" class="form-input">
                            </div>
                        </div>

                        <div class="form-actions">
                            <a href="manage-admins.jsp" class="btn-cancel">Cancel</a>
                            <button type="submit" class="btn-primary"><i class="fas fa-check"></i> Update Admin</button>
                        </div>
                    </form>
                </div>
            </div>
        </main>
    </div>
</body>
</html>