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
    <title>My Profile - Admin Panel</title>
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
                <li>
                    <a href="admin-dashboard.jsp"><i class="fas fa-home"></i> Dashboard</a>
                </li>
                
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
                <div class="page-title">
                    <h1>My Profile</h1>
                </div>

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

            <div class="profile-container">
                
                <div class="profile-left">
                    <div class="card profile-card card-padded">
                        <div class="profile-img-container">
                            <img src="images/stockPFP.png" alt="Admin Avatar">
                        </div>
                        <h2>${currentUser.firstName} ${currentUser.lastName}</h2>
                        <p class="role-text">System Administrator</p>
                        <p class="email-text">${currentUser.email}</p>
                        <div class="profile-meta">
                            <span><i class="fas fa-clock"></i> Joined: Jan 2023</span>
                        </div>
                    </div>
                </div>

                <div class="profile-right">
                    
                    <div class="card card-padded">
                        <div class="card-header">
                            <h3>General Information</h3>
                        </div>
                        <form action="ProfileServlet" method="POST" class="admin-form">
                            <input type="hidden" name="action" value="updateAdminProfile">
                            <c:if test="${not empty param.error}">
                                <div style="background-color: #f8d7da; color: #721c24; padding: 12px 20px; border-radius: 4px; margin-bottom: 20px;">
                                    <i class="fas fa-exclamation-circle"></i> ${param.error}
                                </div>
                            </c:if>
                            <c:if test="${not empty param.success}">
                                <div style="background-color: #d4edda; color: #155724; padding: 12px 20px; border-radius: 4px; margin-bottom: 20px;">
                                    <i class="fas fa-check-circle"></i> Profile updated successfully!
                                </div>
                            </c:if>
                            <div class="form-row">
                                <div class="form-group">
                                    <label>First Name</label>
                                    <input type="text" name="firstName" value="${currentUser.firstName}" class="form-input" required>
                                </div>
                                <div class="form-group">
                                    <label>Last Name</label>
                                    <input type="text" name="lastName" value="${currentUser.lastName}" class="form-input" required>
                                </div>
                            </div>
                            <div class="form-group">
                                <label>Email Address</label>
                                <input type="email" value="${currentUser.email}" class="form-input" readonly style="background-color: #f9f9f9;">
                            </div>
                            <div class="form-group">
                                <label>Phone Number</label>
                                <input type="tel" name="phoneNumber" value="${not empty currentUser.phoneNumber ? currentUser.phoneNumber : ''}" class="form-input">
                            </div>
                            <div class="form-group">
                                <label>Address</label>
                                <input type="text" name="address" value="${not empty currentUser.address ? currentUser.address : ''}" class="form-input">
                            </div>
                            <div class="form-row">
                                <div class="form-group">
                                    <label>Gender</label>
                                    <select name="gender" class="form-select">
                                        <option value="">Not specified</option>
                                        <option value="Male" ${currentUser.gender == 'Male' ? 'selected' : ''}>Male</option>
                                        <option value="Female" ${currentUser.gender == 'Female' ? 'selected' : ''}>Female</option>
                                        <option value="Other" ${currentUser.gender == 'Other' ? 'selected' : ''}>Other</option>
                                    </select>
                                </div>
                            </div>
                            <div class="form-actions">
                                <button type="submit" class="btn-primary">Save Changes</button>
                            </div>
                        </form>
                    </div>

                    <div class="card card-padded" style="margin-top: 25px;">
                        <div class="card-header">
                            <h3>Security Settings</h3>
                        </div>
                        <form action="#" class="admin-form">
                            <div class="form-group">
                                <label>Current Password</label>
                                <input type="password" placeholder="Enter current password" class="form-input">
                            </div>
                            <div class="form-row">
                                <div class="form-group">
                                    <label>New Password</label>
                                    <input type="password" placeholder="Enter new password" class="form-input">
                                </div>
                                <div class="form-group">
                                    <label>Confirm New Password</label>
                                    <input type="password" placeholder="Confirm new password" class="form-input">
                                </div>
                            </div>
                            <div class="form-actions">
                                <button type="submit" class="btn-primary outline">Update Password</button>
                            </div>
                        </form>
                    </div>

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