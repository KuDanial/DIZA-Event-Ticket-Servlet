<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:useBean id="eventDAO" class="com.diza.dao.EventDAO" scope="page" />
<%
    // Fetch published events for display
    java.util.List<com.diza.model.Event> eventList = eventDAO.getAllPublishedEvents();
    request.setAttribute("eventList", eventList);
    
    // Get user from session
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    request.setAttribute("currentUser", user);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DIZA Event Ticket | Home</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>

    <header class="navbar">
        <div class="container nav-container">
            <a href="#" class="logo">
                <img src="images/DIZAET_Logo.png" alt="DIZA Event Ticket">
            </a>

            <div class="search-bar">
                <input type="text" placeholder="Search for events, concerts, activities...">
                <button><i class="fas fa-search"></i></button>
            </div>

            <nav class="nav-links">
                <a href="index.jsp" class="active">Home</a>
                <a href="events.jsp">Events</a>
                <a href="about.jsp">About Us</a>
                <a href="help.jsp">Help</a>
            </nav>

            <c:choose>
                <c:when test="${not empty currentUser}">
                    <div class="user-dropdown">
                        <div class="user-trigger" onclick="toggleDropdown()">
                            <div class="user-avatar">${currentUser.firstName.charAt(0)}${currentUser.lastName.charAt(0)}</div>
                            <span class="user-name-label">${currentUser.firstName} ${currentUser.lastName}</span>
                            <i class="fas fa-caret-down" style="color:#888;"></i>
                        </div>
                        <div class="dropdown-menu" id="userMenu">
                            <div class="dropdown-header-info">
                                <span class="signed-text">Signed in as</span>
                                <span class="role-text">${currentUser.role}</span>
                            </div>
                            <c:choose>
                                <c:when test="${currentUser.role == 'admin'}">
                                    <a href="admin-dashboard.jsp" class="dropdown-item"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
                                    <a href="admin-profile-view.jsp" class="dropdown-item"><i class="fas fa-user"></i> My Profile</a>
                                </c:when>
                                <c:when test="${currentUser.role == 'organizer'}">
                                    <a href="organizer-dashboard.jsp" class="dropdown-item"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
                                    <a href="organizer-profile-view.jsp" class="dropdown-item"><i class="fas fa-user"></i> My Profile</a>
                                </c:when>
                                <c:otherwise>
                                    <a href="attendee-dashboard.jsp" class="dropdown-item"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
                                    <a href="attendee-profile-view.jsp" class="dropdown-item"><i class="fas fa-user"></i> My Profile</a>
                                    <a href="tickets.jsp" class="dropdown-item"><i class="fas fa-ticket-alt"></i> My Ticket History</a>
                                </c:otherwise>
                            </c:choose>
                            <div class="dropdown-divider"></div>
                            <a href="LogoutServlet" class="dropdown-item logout-item"><i class="fas fa-sign-out-alt"></i> Logout</a>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="auth-buttons">
                        <a href="login.jsp" class="btn-login">Log In</a>
                        <a href="register.jsp" class="btn-register">Register</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </header>

    <section class="hero">
        <div class="hero-overlay">
            <h1>Discover Best Events in Malaysia</h1>
            <p>Concerts, Marathons, Seminars & More.</p>
            <a href="#events" class="btn-primary">Browse Events</a>
        </div>
    </section>

    <div class="container filter-section">
        <div class="search-widget">
            <div class="input-group">
                <label>Looking For</label>
                <input type="text" placeholder="Event name or keyword">
            </div>
            <div class="input-group">
                <label>Location</label>
                <select>
                    <option>All Locations</option>
                    <option>Kuala Lumpur</option>
                    <option>Kelantan</option>
                    <option>Penang</option>
                </select>
            </div>
            <div class="input-group">
                <label>Category</label>
                <select>
                    <option>All Categories</option>
                    <option>Concert</option>
                    <option>Sports</option>
                    <option>Seminar</option>
                </select>
            </div>
            <button class="btn-search-widget">Search</button>
        </div>
    </div>

    <section id="events" class="container events-section">
        <div class="section-header">
            <h2>Trending Events Right Now</h2>
            <a href="events.jsp" class="view-all">View All <i class="fas fa-arrow-right"></i></a>
        </div>

        <div class="event-grid">
            <c:choose>
                <c:when test="${not empty eventList}">
                    <c:forEach var="event" items="${eventList}" varStatus="status" end="3">
                        <%
                            java.time.LocalDateTime eventDate = ((com.diza.model.Event) pageContext.getAttribute("event")).getEventDate();
                            String formattedDate = eventDate.getDayOfMonth() + " " + 
                                eventDate.getMonth().toString().substring(0, 3) + " " + eventDate.getYear();
                            pageContext.setAttribute("formattedDate", formattedDate);
                        %>
                        <div class="event-card">
                            <div class="card-content">
                                <h3>${event.title}</h3>
                                <div class="event-meta">
                                    <p><i class="far fa-calendar-alt"></i> ${formattedDate}</p>
                                    <p><i class="fas fa-map-marker-alt"></i> ${event.venueName}</p>
                                </div>
                                <div class="card-footer">
                                    <span class="price">From <strong>RM <fmt:formatNumber value="${event.price}" minFractionDigits="2" maxFractionDigits="2" /></strong></span>
                                    <a href="booking.jsp?eventId=${event.id}" class="btn-buy" style="text-decoration: none; display: inline-block;">Buy Now</a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <p style="grid-column: 1 / -1; text-align: center; padding: 40px; color: #666;">No events available at the moment.</p>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <footer>
        <div class="container footer-content">
            
            <div class="footer-col brand-col">
                <img src="images/DIZAET_LogoWhite.png" alt="DIZA Event Ticket" class="footer-logo">
                <p style="font-size: 12px; text-transform: uppercase; letter-spacing: 1px; color: #666; margin-bottom: 8px;"> In Collaboration With </p>
                
                <div style="display: flex; align-items: center; gap: 15px;">
                        <img src="images/LOGO UiTM OUTLINE 3 (WHITE).png" 
                            alt="UiTM" 
                            style="height: 40px; opacity: 0.8;">
                        
                        <span style="color:#555;">|</span>
                        
                        <img src="images/Google-Gemini-White-Logo.png" 
                            alt="Gemini" 
                            style="height: 40px; opacity: 0.8;">
                </div>

                <p>Your one-stop platform for all event ticketing needs.</p>
            </div>

            <div class="footer-col contact-col">
                <h4>Contact Us</h4>
                <div class="contact-details">
                    <p>
                        <b>Hotline:</b> <br>
                        +60 16-262 4834 / +60 11-6551 3006
                    </p>
                    <p>
                        <b>Email:</b> <br>
                        support@grab.uitm.edu.my
                    </p>
                </div>
            </div>

            <div class="footer-col">
                <h4>Support</h4>
                <ul class="footer-links-list">
                    <li><a href="about.jsp">About Us</a></li>
                    <li><a href="help.jsp">Contact</a></li>
                    <li><a href="help.jsp">FAQ</a></li>
                </ul>
            </div>

            <div class="footer-col">
                <h4>Follow Us</h4>
                <div class="footer-social">
                    <a href="https://www.facebook.com/modannie"><i class="fab fa-facebook"></i></a>
                    <a href="https://x.com/modannyyy"><i class="fab fa-twitter"></i></a>
                    <a href="https://www.instagram.com/tadanny._"><i class="fab fa-instagram"></i></a>
                    <a href="https://discord.gg/95K89KDhTm"><i class="fab fa-discord"></i></a>
                </div>
            </div>

        </div>

        <div class="footer-bottom">
            <p>&copy; 2026 DIZAZ Group. All Rights Reserved.</p>
        </div>
    </footer>

    <script>
        function toggleDropdown() {
            var menu = document.getElementById("userMenu");
            if (menu) {
                menu.style.display = menu.style.display === "flex" ? "none" : "flex";
            }
        }
        window.onclick = function(event) {
            if (!event.target.closest('.user-dropdown')) {
                var menu = document.getElementById("userMenu");
                if (menu) menu.style.display = "none";
            }
        }
    </script>
</body>
</html>