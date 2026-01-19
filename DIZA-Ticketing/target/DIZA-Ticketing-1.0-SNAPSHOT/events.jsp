<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    // Get user from session
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    request.setAttribute("currentUser", user);
    
    // Get eventList from request (set by PublicEventServlet)
    if (request.getAttribute("eventList") == null) {
        com.diza.dao.EventDAO eventDAO = new com.diza.dao.EventDAO();
        java.util.List<com.diza.model.Event> eventList = eventDAO.getAllPublishedEvents();
        request.setAttribute("eventList", eventList);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DIZA Event Ticket | Browse Events</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

</head>
<body>

    <header class="navbar">
        <div class="container nav-container">
            <a href="index.jsp" class="logo">
                <img src="images/DIZAET_Logo.png" alt="DIZA Event Ticket">
            </a>

            <div class="search-bar">
                <input type="text" placeholder="Search for events, concerts, activities...">
                <button><i class="fas fa-search"></i></button>
            </div>

            <nav class="nav-links">
                <a href="index.jsp">Home</a>
                <a href="events.jsp" class="active">Events</a>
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
                        <a href="login.jsp" class="btn-login">Log in</a>
                        <a href="register.jsp" class="btn-register">Register</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </header>

    <section class="hero" style="height: 250px;">
        <div class="hero-overlay">
            <h1>All Events</h1>
            <p>Explore concerts, workshops, and sports happening near you.</p>
        </div>
    </section>

    <div class="events-page-container">
        
        <aside class="filter-sidebar">
            <div class="filter-group">
                <h4>Categories</h4>
                <label class="filter-option"><input type="checkbox"> Concerts</label>
                <label class="filter-option"><input type="checkbox"> Sports</label>
                <label class="filter-option"><input type="checkbox"> Workshops</label>
                <label class="filter-option"><input type="checkbox"> Conferences</label>
            </div>

            <div class="filter-group">
                <h4>Location</h4>
                <label class="filter-option"><input type="checkbox"> Kuala Lumpur</label>
                <label class="filter-option"><input type="checkbox"> Kelantan</label>
                <label class="filter-option"><input type="checkbox"> Penang</label>
                <label class="filter-option"><input type="checkbox"> Online</label>
            </div>

            <div class="filter-group">
                <h4>Price Range</h4>
                <label class="filter-option"><input type="radio" name="price"> Any Price</label>
                <label class="filter-option"><input type="radio" name="price"> Under RM 50</label>
                <label class="filter-option"><input type="radio" name="price"> RM 50 - RM 150</label>
                <label class="filter-option"><input type="radio" name="price"> RM 150+</label>
            </div>
            
            <button class="btn-primary" style="width: 100%; font-size: 14px;">Apply Filters</button>
        </aside>

        <main class="events-main-content">
            <div class="events-header-bar">
                <h3>Showing <c:out value="${not empty eventList ? eventList.size() : 0}" /> Events</h3>
                <select class="sort-select">
                    <option>Sort by: Newest</option>
                    <option>Sort by: Price (Low to High)</option>
                    <option>Sort by: Price (High to Low)</option>
                </select>
            </div>

            <div class="event-grid">
                <c:choose>
                    <c:when test="${not empty eventList}">
                        <c:forEach var="event" items="${eventList}" varStatus="status">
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
                                        <span class="price">
                                            <c:choose>
                                                <c:when test="${event.price == 0}">
                                                    <strong>Free</strong>
                                                </c:when>
                                                <c:otherwise>
                                                    From <strong>RM <fmt:formatNumber value="${event.price}" minFractionDigits="2" maxFractionDigits="2" /></strong>
                                                </c:otherwise>
                                            </c:choose>
                                        </span>
                                        <a href="booking.jsp?eventId=${event.id}" class="btn-buy" style="text-decoration: none; display: inline-block;">
                                            <c:choose>
                                                <c:when test="${event.price == 0}">Register</c:when>
                                                <c:otherwise>Buy Now</c:otherwise>
                                            </c:choose>
                                        </a>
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

            <div class="pagination">
                <a href="#" class="page-link"><i class="fas fa-chevron-left"></i></a>
                <a href="#" class="page-link active">1</a>
                <a href="#" class="page-link">2</a>
                <a href="#" class="page-link">3</a>
                <a href="#" class="page-link"><i class="fas fa-chevron-right"></i></a>
            </div>

        </main>
    </div>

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