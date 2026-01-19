<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    if (user == null || !"organizer".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    request.setAttribute("currentUser", user);
    
    // Get organizer profile for company name
    com.diza.dao.OrganizerDAO orgDAO = new com.diza.dao.OrganizerDAO();
    com.diza.model.OrganizerProfile orgProfile = orgDAO.getProfileByUserId(user.getId());
    request.setAttribute("orgProfile", orgProfile);
    
    // Get organizer's events statistics
    if (request.getAttribute("totalEvents") == null) {
        com.diza.dao.EventDAO eventDAO = new com.diza.dao.EventDAO();
        java.util.List<com.diza.model.Event> orgEvents = eventDAO.getEventsByOrganizer(user.getId());
        int totalEvents = orgEvents != null ? orgEvents.size() : 0;
        int publishedEvents = 0;
        int draftEvents = 0;
        
        if (orgEvents != null) {
            for (com.diza.model.Event e : orgEvents) {
                if ("published".equals(e.getStatus())) {
                    publishedEvents++;
                } else if ("draft".equals(e.getStatus())) {
                    draftEvents++;
                }
            }
        }
        
        request.setAttribute("totalEvents", totalEvents);
        request.setAttribute("publishedEvents", publishedEvents);
        request.setAttribute("draftEvents", draftEvents);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Organizer Dashboard - EventApp</title>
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
                <li class="active">
                    <a href="organizer-dashboard.jsp"><i class="fas fa-home"></i> Dashboard</a>
                </li>
                
                <li class="menu-header">My Events</li>
                <li>
                    <a href="organizer-events-addNew.jsp"><i class="fas fa-plus-circle"></i> Create New Event</a>
                </li>
                <li>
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
                    <h1>Dashboard Overview</h1>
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
                
                <div class="welcome-banner">
                    <h2>Welcome back, <c:choose><c:when test="${not empty orgProfile.companyName}">${orgProfile.companyName}</c:when><c:otherwise>${currentUser.firstName}</c:otherwise></c:choose>! 👋</h2>
                    <p>Here's what's happening with your events today.</p>
                </div>

                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-icon icon-revenue"><i class="fas fa-calendar-alt"></i></div>
                        <div class="stat-info">
                            <h3>${totalEvents}</h3>
                            <p>Total Events Created</p>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon icon-sales"><i class="fas fa-check-circle"></i></div>
                        <div class="stat-info">
                            <h3>${publishedEvents}</h3>
                            <p>Published Events</p>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon icon-events"><i class="fas fa-file-alt"></i></div>
                        <div class="stat-info">
                            <h3>${draftEvents}</h3>
                            <p>Draft Events</p>
                        </div>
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