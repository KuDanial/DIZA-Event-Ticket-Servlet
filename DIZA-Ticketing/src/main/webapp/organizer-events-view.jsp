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
    
    // Get event ID from request parameter
    String eventIdParam = request.getParameter("id");
    com.diza.model.Event event = null;
    if (eventIdParam != null && !eventIdParam.isEmpty()) {
        try {
            int eventId = Integer.parseInt(eventIdParam);
            com.diza.dao.EventDAO eventDAO = new com.diza.dao.EventDAO();
            event = eventDAO.getEventById(eventId);
            if (event == null || event.getOrganizerId() != user.getId()) {
                response.sendRedirect("organizer-events.jsp?error=notfound");
                return;
            }
            request.setAttribute("event", event);
        } catch (NumberFormatException e) {
            response.sendRedirect("organizer-events.jsp?error=invalid");
            return;
        }
    } else {
        response.sendRedirect("organizer-events.jsp?error=noevent");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Event Details</title>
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
                    <a href="organizer-profile.jsp"><i class="fas fa-user-cog"></i> Org Profile</a>
                </li>
            </ul>
        </aside>

        <main class="main-content">
            <header class="top-bar">
                <div class="page-title"><h1>Event Details</h1></div>
            </header>

            <div class="content-padding">
                <div class="card card-padded">
                    <div class="card-header">
                        <h3>Event Overview</h3>
                        <a href="organizer-events.jsp" class="btn-cancel" style="font-size:12px;">&larr; Back to List</a>
                    </div>

                    <%
                        java.time.LocalDateTime eventDate = ((com.diza.model.Event) request.getAttribute("event")).getEventDate();
                        String formattedDate = eventDate.getDayOfMonth() + " " + 
                            eventDate.getMonth().toString().substring(0, 3) + " " + eventDate.getYear() + " - " +
                            String.format("%02d:%02d", eventDate.getHour(), eventDate.getMinute());
                        pageContext.setAttribute("formattedDate", formattedDate);
                    %>
                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">Event ID</div>
                            <div class="view-value">#EVT-${event.id}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Status</div>
                            <div class="view-value">
                                <c:choose>
                                    <c:when test="${event.status == 'published'}"><span class="badge-published">Published</span></c:when>
                                    <c:when test="${event.status == 'draft'}"><span class="badge-draft">Draft</span></c:when>
                                    <c:when test="${event.status == 'cancelled'}"><span class="badge-cancelled">Cancelled</span></c:when>
                                    <c:when test="${event.status == 'completed'}"><span class="badge-past">Completed</span></c:when>
                                    <c:otherwise><span class="status ${event.status}">${event.status}</span></c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">Event Title</div>
                            <div class="view-value">${event.title}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Image</div>
                            <div class="view-value">${not empty event.imagePath ? event.imagePath : 'No image'}</div>
                        </div>
                    </div>

                    <div class="form-group">
                        <div class="view-label">Description</div>
                        <div class="view-value">${not empty event.description ? event.description : 'No description provided'}</div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">Event Date & Time</div>
                            <div class="view-value">${formattedDate}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Capacity</div>
                            <div class="view-value">${event.capacity} Pax</div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">Ticket Price</div>
                            <div class="view-value" style="color: #27ae60; font-weight: bold;">
                                <c:choose>
                                    <c:when test="${event.price == 0}">Free</c:when>
                                    <c:otherwise>RM <fmt:formatNumber value="${event.price}" minFractionDigits="2" maxFractionDigits="2" /></c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Total Capacity</div>
                            <div class="view-value">${event.capacity} Tickets</div>
                        </div>
                    </div>

                    <div class="form-section-title" style="margin-top: 20px; border-bottom: 1px solid #eee; padding-bottom: 10px; margin-bottom: 15px; font-size: 16px; font-weight: 600;">Venue Details</div>

                    <div class="form-row">
                        <div class="form-group">
                            <div class="view-label">Venue Name</div>
                            <div class="view-value">${event.venueName}</div>
                        </div>
                        <div class="form-group">
                            <div class="view-label">Capacity</div>
                            <div class="view-value">${event.capacity} Pax</div>
                        </div>
                    </div>

                    <div class="form-group">
                        <div class="view-label">Address</div>
                        <div class="view-value">${event.venueAddress}</div>
                    </div>

                    <div class="form-actions">
                        <a href="organizer-events-edit.jsp?id=${event.id}" class="btn-primary">
                            <i class="fas fa-pen"></i> Edit Event
                        </a>
                    </div>

                </div>
            </div>
        </main>
    </div>
</body>
</html>