<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    if (user == null || !"organizer".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    request.setAttribute("currentUser", user);
    
    // Get organizer profile
    com.diza.dao.OrganizerDAO orgDAO = new com.diza.dao.OrganizerDAO();
    com.diza.model.OrganizerProfile orgProfile = orgDAO.getProfileByUserId(user.getId());
    request.setAttribute("orgProfile", orgProfile);
    
    // Get organizer events
    if (request.getAttribute("eventList") == null) {
        com.diza.dao.EventDAO eventDAO = new com.diza.dao.EventDAO();
        java.util.List<com.diza.model.Event> eventList = eventDAO.getEventsByOrganizer(user.getId());
        request.setAttribute("eventList", eventList);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Events - Organizer Panel</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="styledashboard.css">
</head>
<body class="org-theme">

    <div class="dashboard-container">
        
        <aside class="sidebar">
            <div class="brand">
                <img src="images/DIZAET_LogoWhite.png" alt="DIZAET Logo" class="brand-logo">
                <h2>EventApp <span class="badge">ORG</span></h2>
            </div>
            
            <ul class="nav-links">
                <li>
                    <a href="organizer-dashboard.jsp"><i class="fas fa-home"></i> Dashboard</a>
                </li>
                
                <li class="menu-header">My Events</li>
                <li>
                    <a href="organizer-events-addNew.jsp"><i class="fas fa-plus-circle"></i> Create New Event</a>
                </li>
                
                <li class="active">
                    <a href="organizer-events.jsp"><i class="fas fa-calendar-alt"></i> My Events List</a>
                </li>
                
                <li class="menu-header">Account</li>
                <li>
                    <a href="organizer-profile-view.jsp"><i class="fas fa-user-cog"></i> Org Profile</a>
                </li>
            </ul>
        </aside>

        <main class="main-content">
            
            <header class="top-bar">
                <div class="page-title">
                    <h1>My Events List</h1>
                </div>

                <div class="user-menu">
                    <button class="user-btn" onclick="toggleDropdown()">
                        <img src="https://ui-avatars.com/api?name=${currentUser.firstName}+${currentUser.lastName}" alt="Org" class="avatar">
                        <span class="username">
                            <c:choose>
                                <c:when test="${not empty orgProfile.companyName}">${orgProfile.companyName}</c:when>
                                <c:otherwise>${currentUser.firstName} ${currentUser.lastName}</c:otherwise>
                            </c:choose>
                        </span>
                        <i class="fas fa-chevron-down"></i>
                    </button>
                    
                    <div class="dropdown-content" id="orgDropdown">
                        <div class="dropdown-header">
                            <p>Logged in as Organizer</p>
                        </div>
                        <a href="organizer-profile-view.jsp"><i class="fas fa-user-cog"></i> My Profile</a>
                        <div class="divider"></div>
                        <a href="LogoutServlet" class="logout"><i class="fas fa-sign-out-alt"></i> Log Out</a>
                    </div>
                </div>
            </header>

            <div class="content-padding">
                <div class="card card-padded">

                    <div class="table-controls">
                        <div class="left-controls">
                            <div class="search-wrapper">
                                <i class="fas fa-search"></i>
                                <input type="text" placeholder="Search events by title, venue, or ID...">
                            </div>
                        </div>
                        
                        <a href="organizer-events-addNew.jsp" class="btn-create">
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
                                    <th>Venue Info (Name, Addr, Cap)</th>
                                    <th>Status</th>
                                    <th class="text-right">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty eventList}">
                                        <c:forEach var="event" items="${eventList}">
                                            <%
                                                com.diza.model.Event e = (com.diza.model.Event) pageContext.getAttribute("event");
                                                // Truncate description
                                                String desc = e.getDescription();
                                                if (desc != null && desc.length() > 80) {
                                                    desc = desc.substring(0, 77) + "...";
                                                }
                                                pageContext.setAttribute("shortDesc", desc != null ? desc : "");
                                            %>
                                            <tr>
                                                <td class="col-id">#E-${event.id}</td>
                                                <td class="col-title">${event.title}</td>
                                                <td class="col-desc" title="${event.description}">
                                                    ${shortDesc}
                                                </td>
                                                <td class="col-price">
                                                    <c:choose>
                                                        <c:when test="${event.price == 0}">Free</c:when>
                                                        <c:otherwise>RM <fmt:formatNumber value="${event.price}" minFractionDigits="2" maxFractionDigits="2" /></c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <div class="venue-info">
                                                        <span class="venue-name">${event.venueName}</span>
                                                        <span class="venue-addr">${event.venueAddress}</span>
                                                        <span class="venue-cap">Cap: ${event.capacity}</span>
                                                    </div>
                                                </td>
                                                <td>
                                                    <span class="status ${event.status == 'published' ? 'active' : 'inactive'}">${event.status}</span>
                                                    <c:if test="${event.status == 'draft'}">
                                                        <form action="OrganizerEventServlet" method="POST" style="display: inline;">
                                                            <input type="hidden" name="action" value="updateStatus">
                                                            <input type="hidden" name="id" value="${event.id}">
                                                            <input type="hidden" name="status" value="published">
                                                            <button type="submit" class="btn-action" title="Publish Event" style="background: #28a745; color: white; padding: 5px 10px; border: none; border-radius: 3px; cursor: pointer; font-size: 12px;">
                                                                <i class="fas fa-check"></i> Publish
                                                            </button>
                                                        </form>
                                                    </c:if>
                                                    <c:if test="${event.status == 'published'}">
                                                        <form action="OrganizerEventServlet" method="POST" style="display: inline;">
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
                                                    <a href="organizer-events-view.jsp?id=${event.id}" class="btn-action view" title="View Details"><i class="fas fa-eye"></i></a>
                                                    <a href="organizer-events-edit.jsp?id=${event.id}" class="btn-action edit" title="Edit"><i class="fas fa-pen"></i></a>
                                                    <button class="btn-action delete" title="Delete"><i class="fas fa-trash"></i></button>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="6" style="text-align: center; padding: 40px; color: #666;">
                                                No events found. <a href="organizer-events-addNew.jsp">Create your first event</a>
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
            document.getElementById("orgDropdown").classList.toggle("show");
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