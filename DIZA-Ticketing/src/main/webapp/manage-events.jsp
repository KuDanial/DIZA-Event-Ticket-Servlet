<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    request.setAttribute("currentUser", user);
    
    // Get all events
    if (request.getAttribute("allEvents") == null) {
        com.diza.dao.EventDAO eventDAO = new com.diza.dao.EventDAO();
        java.util.List<com.diza.model.Event> allEvents = eventDAO.getAllEvents();
        request.setAttribute("allEvents", allEvents);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Events - Admin Panel</title>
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
                <li class="active"><a href="manage-events.jsp"><i class="fas fa-calendar-alt"></i> Manage Events</a></li>
                <li class="menu-header">System</li>
                <li><a href="manage-admins.jsp"><i class="fas fa-user-shield"></i> Manage Admins</a></li>
            </ul>
        </aside>

        <main class="main-content">
            
            <header class="top-bar">
                <div class="page-title">
                    <h1>Manage Events</h1>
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
                            <input type="text" placeholder="Search events...">
                        </div>
                        <a href="manage-events-addNew.jsp" class="btn-primary">
                            <i class="fas fa-plus"></i> Add New Event
                        </a>
                    </div>

                    <div class="table-responsive">
                        <table class="styled-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Title</th>
                                    <th>Description</th>
                                    <th>Price</th>
                                    <th>Venue Info</th>
                                    <th>Organizer</th>
                                    <th>Status</th>
                                    <th class="text-right">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty allEvents}">
                                        <c:forEach var="event" items="${allEvents}">
                                            <%
                                                com.diza.model.Event e = (com.diza.model.Event) pageContext.getAttribute("event");
                                                // Get organizer info
                                                com.diza.dao.UserDAO userDAO = new com.diza.dao.UserDAO();
                                                com.diza.model.User organizer = userDAO.getUserById(e.getOrganizerId());
                                                String organizerName = organizer != null ? organizer.getFirstName() + " " + organizer.getLastName() : "Unknown";
                                                
                                                // Get organizer profile for company name
                                                com.diza.dao.OrganizerDAO orgDAO = new com.diza.dao.OrganizerDAO();
                                                com.diza.model.OrganizerProfile orgProfile = orgDAO.getProfileByUserId(e.getOrganizerId());
                                                if (orgProfile != null && orgProfile.getCompanyName() != null && !orgProfile.getCompanyName().isEmpty()) {
                                                    organizerName = orgProfile.getCompanyName();
                                                }
                                                pageContext.setAttribute("organizerName", organizerName);
                                                
                                                // Truncate description
                                                String desc = e.getDescription();
                                                if (desc != null && desc.length() > 50) {
                                                    desc = desc.substring(0, 47) + "...";
                                                }
                                                pageContext.setAttribute("shortDesc", desc != null ? desc : "");
                                            %>
                                            <tr>
                                                <td class="col-id">#E-${event.id}</td>
                                                <td class="col-title">${event.title}</td>
                                                <td class="col-desc" title="${event.description}">
                                                    ${shortDesc}
                                                </td>
                                                <td class="col-price">RM <fmt:formatNumber value="${event.price}" minFractionDigits="2" maxFractionDigits="2" /></td>
                                                <td>
                                                    <div class="venue-info">
                                                        <span class="venue-name">${event.venueName}</span>
                                                        <span class="venue-addr">${event.venueAddress}</span>
                                                    </div>
                                                </td>
                                                <td class="organizer-info">${organizerName}</td>
                                                <td>
                                                    <span class="status ${event.status}">${event.status}</span>
                                                    <c:if test="${event.status == 'draft'}">
                                                        <form action="AdminEventServlet" method="POST" style="display: inline;">
                                                            <input type="hidden" name="action" value="updateStatus">
                                                            <input type="hidden" name="id" value="${event.id}">
                                                            <input type="hidden" name="status" value="published">
                                                            <button type="submit" class="btn-action" title="Publish Event" style="background: #28a745; color: white; padding: 5px 10px; border: none; border-radius: 3px; cursor: pointer; font-size: 12px;">
                                                                <i class="fas fa-check"></i> Publish
                                                            </button>
                                                        </form>
                                                    </c:if>
                                                    <c:if test="${event.status == 'published'}">
                                                        <form action="AdminEventServlet" method="POST" style="display: inline;">
                                                            <input type="hidden" name="action" value="updateStatus">
                                                            <input type="hidden" name="id" value="${event.id}">
                                                            <input type="hidden" name="status" value="draft">
                                                            <button type="submit" class="btn-action" title="Unpublish Event" style="background: #dc3545; color: white; padding: 5px 10px; border: none; border-radius: 3px; cursor: pointer; font-size: 12px;">
                                                                <i class="fas fa-times"></i> Unpublish
                                                            </button>
                                                        </form>
                                                    </c:if>
                                                </td>
                                                <td class="text-right">
                                                    <a href="manage-events-view.jsp?id=${event.id}" class="btn-action view" title="View Details"><i class="fas fa-eye"></i></a>
                                                    <a href="manage-events-edit.jsp?id=${event.id}" class="btn-action edit" title="Edit"><i class="fas fa-pen"></i></a>
                                                    <form action="EventManagementServlet" method="POST" style="display: inline;">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="eventId" value="${event.id}">
                                                        <button type="submit" class="btn-action delete" title="Delete" onclick="return confirm('Are you sure you want to delete this event?');"><i class="fas fa-trash"></i></button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="8" style="text-align: center; padding: 40px; color: #666;">
                                                No events found.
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