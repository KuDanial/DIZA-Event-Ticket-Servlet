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
    
    String eventIdParam = request.getParameter("id");
    com.diza.model.Event eventToEdit = null;
    if (eventIdParam != null && !eventIdParam.isEmpty()) {
        try {
            int eventId = Integer.parseInt(eventIdParam);
            com.diza.dao.EventDAO eventDAO = new com.diza.dao.EventDAO();
            eventToEdit = eventDAO.getEventById(eventId);
            if (eventToEdit == null || eventToEdit.getOrganizerId() != user.getId()) {
                response.sendRedirect("organizer-events.jsp?error=notfound");
                return;
            }
            request.setAttribute("eventToEdit", eventToEdit);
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
    <title>Edit Event</title>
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
                <div class="page-title"><h1>Edit Event</h1></div>
                <div class="user-menu">
                    <button class="user-btn" onclick="toggleDropdown()">
                        <img src="https://ui-avatars.com/api?name=${currentUser.firstName}+${currentUser.lastName}" alt="Org" class="avatar">
                        <span class="username">${currentUser.firstName} ${currentUser.lastName}</span>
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
                    <div class="card-header">
                        <h3>Update Event</h3>
                        <span class="optional-tag">ID: #EVT-${eventToEdit.id}</span>
                    </div>
                    
                    <form action="OrganizerEventServlet" method="POST" class="admin-form">
                        <input type="hidden" name="action" value="updateEvent">
                        <input type="hidden" name="id" value="${eventToEdit.id}">
                        
                        <div class="form-section-title">General Information</div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label>Event Title <span>*</span></label>
                                <input type="text" name="title" value="Tech Innovation Summit 2024" class="form-input" required>
                            </div>
                            <div class="form-group">
                                <label>Category <span>*</span></label>
                                <select name="category" class="form-select">
                                    <option value="Technology" selected>Technology</option>
                                    <option value="Music">Music</option>
                                    <option value="Business">Business</option>
                                </select>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Description</label>
                            <textarea name="description" class="form-textarea">Annual summit for tech leaders to discuss AI, Future Tech, and digital transformation.</textarea>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Ticket Price (RM) <span>*</span></label>
                                <input type="number" name="price" value="150.00" class="form-input" step="0.01" required>
                            </div>
                            <div class="form-group">
                                <label>Total Ticket Quantity <span>*</span></label>
                                <input type="number" name="ticketQuantity" value="500" class="form-input" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Status</label>
                                <select name="status" class="form-select">
                                    <option value="Draft">Draft</option>
                                    <option value="Published" selected>Published</option>
                                    <option value="Cancelled">Cancelled</option>
                                </select>
                            </div>
                        </div>

                        <div class="form-section-title">Date & Time</div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label>Start Date & Time</label>
                                <input type="datetime-local" name="startDate" value="2024-12-12T09:00" class="form-input" required>
                            </div>
                            <div class="form-group">
                                <label>End Date & Time</label>
                                <input type="datetime-local" name="endDate" value="2024-12-12T18:00" class="form-input" required>
                            </div>
                        </div>

                        <div class="form-section-title">Venue Information</div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Venue Name</label>
                                <input type="text" name="venueName" value="KL Convention Centre" class="form-input" required>
                            </div>
                            <div class="form-group">
                                <label>Venue Capacity</label>
                                <input type="number" name="capacity" value="500" class="form-input">
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Full Address</label>
                            <textarea name="address" class="form-textarea">Jalan Pinang, Kuala Lumpur City Centre, 50088 Kuala Lumpur</textarea>
                        </div>

                        <div class="form-actions">
                            <a href="organizer-events.jsp" class="btn-cancel">Cancel</a>
                            <button type="submit" class="btn-primary"><i class="fas fa-check"></i> Update Event</button>
                        </div>
                    </form>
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