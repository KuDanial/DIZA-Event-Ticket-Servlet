<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    request.setAttribute("currentUser", user);
    
    // Get attendee list
    if (request.getAttribute("userList") == null) {
        com.diza.dao.UserDAO userDAO = new com.diza.dao.UserDAO();
        java.util.List<com.diza.model.User> userList = userDAO.getUsersByRole("attendee");
        request.setAttribute("userList", userList);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Attendees - Admin Panel</title>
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
                <li class="active">
                    <a href="manage-attendees.jsp"><i class="fas fa-user"></i> Manage Attendees</a>
                </li>
                <li>
                    <a href="manage-organizers.jsp"><i class="fas fa-briefcase"></i> Manage Organizers</a>
                </li>
                <li>
                    <a href="manage-events.jsp"><i class="fas fa-calendar-alt"></i> Manage Events</a>
                </li>

                <li class="menu-header">System</li>
                <li>
                    <a href="manage-admins.jsp"><i class="fas fa-user-shield"></i> Manage Admins</a>
                </li>
            </ul>
        </aside>

        <main class="main-content">
            
            <header class="top-bar">
                <div class="page-title">
                    <h1>Manage Attendees</h1>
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

            <div class="content-padding">
                <div class="card card-padded">
                    
                    <div class="table-controls">
                        <div class="search-wrapper">
                            <i class="fas fa-search"></i>
                            <input type="text" placeholder="Search by name or email...">
                        </div>
                        <a href="manage-attendees-addNew.jsp" class="btn-primary">
                            <i class="fas fa-plus"></i> Add New Attendee
                        </a>
                    </div>

                    <div class="table-responsive">
                        <table class="styled-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Attendee Info</th>
                                    <th>Date Joined</th>
                                    <th>Status</th>
                                    <th class="text-right">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty userList}">
                                        <c:forEach var="attendee" items="${userList}">
                                            <tr>
                                                <td>#A-${attendee.id}</td>
                                                <td>
                                                    <div class="user-cell">
                                                        <img src="https://ui-avatars.com/api?name=${attendee.firstName}+${attendee.lastName}" alt="User">
                                                        <div class="user-info">
                                                            <span class="name">${attendee.firstName} ${attendee.lastName}</span>
                                                            <span class="email">${attendee.email}</span>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>N/A</td>
                                                <td><span class="status ${attendee.status == 'active' ? 'active' : 'banned'}">${attendee.status}</span></td>
                                                <td class="text-right">
                                                    <a href="manage-attendees-view.jsp?id=${attendee.id}" class="btn-action view" title="View Details"><i class="fas fa-eye"></i></a>
                                                    <a href="manage-attendees-edit.jsp?id=${attendee.id}" class="btn-action edit" title="Edit"><i class="fas fa-pen"></i></a>
                                                    <form action="AttendeeManagementServlet" method="POST" style="display: inline;">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="attendeeId" value="${attendee.id}">
                                                        <button type="submit" class="btn-action delete" title="Delete" onclick="return confirm('Are you sure you want to delete this attendee?');"><i class="fas fa-trash"></i></button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="5" style="text-align: center; padding: 40px; color: #666;">
                                                No attendees found.
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>

                    <div class="pagination">
                        <button class="page-btn"><i class="fas fa-chevron-left"></i></button>
                        <button class="page-btn active">1</button>
                        <button class="page-btn">2</button>
                        <button class="page-btn">3</button>
                        <button class="page-btn"><i class="fas fa-chevron-right"></i></button>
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