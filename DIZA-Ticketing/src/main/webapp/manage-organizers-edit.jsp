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
    com.diza.model.User organizerToEdit = null;
    com.diza.model.OrganizerProfile orgProfile = null;
    if (userIdParam != null && !userIdParam.isEmpty()) {
        try {
            int userId = Integer.parseInt(userIdParam);
            com.diza.dao.UserDAO userDAO = new com.diza.dao.UserDAO();
            organizerToEdit = userDAO.getUserById(userId);
            if (organizerToEdit == null || !"organizer".equals(organizerToEdit.getRole())) {
                response.sendRedirect("manage-organizers.jsp?error=notfound");
                return;
            }
            request.setAttribute("organizerToEdit", organizerToEdit);
            
            com.diza.dao.OrganizerDAO orgDAO = new com.diza.dao.OrganizerDAO();
            orgProfile = orgDAO.getProfileByUserId(userId);
            request.setAttribute("orgProfile", orgProfile);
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
    <title>Edit Organizer</title>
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
                <div class="page-title"><h1>Edit Organizer</h1></div>
                <div class="user-menu">
                    <button class="user-btn" onclick="toggleDropdown()">
                        <img src="https://ui-avatars.com/api?name=${currentUser.firstName}+${currentUser.lastName}" alt="Admin" class="avatar">
                        <span class="username">${currentUser.firstName} ${currentUser.lastName}</span>
                        <i class="fas fa-chevron-down"></i>
                    </button>
                    <div class="dropdown-content" id="adminDropdown">
                        <div class="dropdown-header">
                            <p>Logged in as Admin</p>
                        </div>
                        <a href="admin-profile-view.jsp"><i class="fas fa-user-cog"></i> My Profile</a>
                        <div class="divider"></div>
                        <a href="LogoutServlet" class="logout"><i class="fas fa-sign-out-alt"></i> Log Out</a>
                    </div>
                </div>
            </header>

            <div class="content-padding">
                <div class="card card-padded">
                    <div class="card-header">
                        <h3>Update Information</h3>
                        <span class="optional-tag">ID: #ORG-${organizerToEdit.id}</span>
                    </div>
                    
                    <c:if test="${not empty param.error}">
                        <div class="alert alert-error" style="margin-bottom: 20px;">
                            <i class="fas fa-exclamation-circle"></i>
                            <c:choose>
                                <c:when test="${param.error eq 'exists'}">Email already in use.</c:when>
                                <c:when test="${param.error eq 'required'}">Please fill in all required fields.</c:when>
                                <c:when test="${param.error eq 'email'}">Please enter a valid email address.</c:when>
                                <c:otherwise>An error occurred. Please try again.</c:otherwise>
                            </c:choose>
                        </div>
                    </c:if>
                    
                    <form action="AdminUserServlet" method="POST" class="admin-form">
                        <input type="hidden" name="action" value="updateOrganizer">
                        <input type="hidden" name="id" value="${organizerToEdit.id}">
                        
                        <div class="form-section-title">Personal Information</div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label>First Name <span>*</span></label>
                                <input type="text" name="firstName" value="${organizerToEdit.firstName}" class="form-input" required>
                            </div>
                            <div class="form-group">
                                <label>Last Name <span>*</span></label>
                                <input type="text" name="lastName" value="${organizerToEdit.lastName}" class="form-input" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Personal Email <span>*</span></label>
                                <input type="email" name="email" value="${organizerToEdit.email}" class="form-input" required>
                            </div>
                            <div class="form-group">
                                <label>Username (Read Only)</label>
                                <input type="text" name="username" value="${organizerToEdit.username}" class="form-input" readonly style="background:#f9f9f9; color:#777;">
                            </div>
                        </div>

                        <div class="form-section-title">Organization Details</div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Company Name <span>*</span></label>
                                <input type="text" name="companyName" value="${orgProfile.companyName}" class="form-input" required>
                            </div>
                            <div class="form-group">
                                <label>Business Phone <span>*</span></label>
                                <input type="tel" name="businessPhone" value="${orgProfile.businessPhone}" class="form-input" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Business Email</label>
                                <input type="email" name="businessEmail" value="contact@globaltech.com" class="form-input">
                            </div>
                            <div class="form-group">
                                <label>Website URL</label>
                                <input type="url" name="websiteUrl" value="https://globaltech.com" class="form-input">
                            </div>
                        </div>

                        <div class="form-group">
                            <label>About Description</label>
                            <textarea name="aboutDescription" class="form-textarea">Leading organizer for technology and software conferences in Southeast Asia.</textarea>
                        </div>

                        <div class="form-actions">
                            <a href="manage-organizers.jsp" class="btn-cancel">Cancel</a>
                            <button type="submit" class="btn-primary"><i class="fas fa-check"></i> Update Organizer</button>
                        </div>
                    </form>
                </div>
            </div>
        </main>
    </div>

    <script>
        function toggleDropdown() {
            document.getElementById("adminDropdown").classList.toggle("show");
        }
        window.onclick = function(event) {
            if (!event.target.closest('.user-btn')) {
                var dropdowns = document.getElementsByClassName("dropdown-content");
                for (var i = 0; i < dropdowns.length; i++) {
                    var openDropdown = dropdowns[i];
                    if (openDropdown.classList.contains('show')) {
                        openDropdown.classList.remove('show');
                    }
                }
            }
        }
    </script>
</body>
</html>