<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    request.setAttribute("currentUser", user);
    
    // Get bookingList from request (set by BookingServlet)
    if (request.getAttribute("bookingList") == null) {
        com.diza.dao.BookingDAO bookingDAO = new com.diza.dao.BookingDAO();
        java.util.List<com.diza.model.Booking> bookingList = bookingDAO.getBookingsByUser(user.getId());
        request.setAttribute("bookingList", bookingList);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Ticket History | DIZA Event Ticket</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>

    <header class="navbar">
        <div class="container nav-container">
            <a href="attendee-dashboard.jsp" class="logo">
                <img src="images/DIZAET_Logo.png" alt="DIZA Event Ticket">
            </a>

            <div class="search-bar">
                <input type="text" placeholder="Search for events, concerts, activities...">
                <button><i class="fas fa-search"></i></button>
            </div>

            <nav class="nav-links">
                <a href="attendee-dashboard.jsp">Home</a>
                <a href="events.jsp">Events</a>
                <a href="about.jsp">About Us</a>
                <a href="help.jsp">Help</a>
            </nav>

            <div class="user-dropdown">
                <div class="user-trigger" onclick="toggleDropdown()">
                    <div class="user-avatar">${currentUser.firstName.charAt(0)}${currentUser.lastName.charAt(0)}</div>
                    <span class="user-name-label">${currentUser.firstName} ${currentUser.lastName}</span>
                    <i class="fas fa-caret-down" style="color:#888;"></i>
                </div>

                <div class="dropdown-menu" id="userMenu">
                    <div class="dropdown-header-info">
                        <span class="signed-text">Signed in as</span>
                        <span class="role-text">Attendee</span>
                    </div>
                    <a href="attendee-profile-view.jsp" class="dropdown-item"><i class="fas fa-user"></i> My Profile</a>
                    <a href="tickets.jsp" class="dropdown-item active"><i class="fas fa-ticket-alt"></i> My Ticket History</a>
                    <div class="dropdown-divider"></div>
                    <a href="LogoutServlet" class="dropdown-item logout-item"><i class="fas fa-sign-out-alt"></i> Logout</a>
                </div>
            </div>
        </div>
    </header>

    <div class="history-container">
        <div class="page-header">
            <h2>My Ticket History</h2>
        </div>

        <c:choose>
            <c:when test="${not empty bookingList}">
                <c:forEach var="booking" items="${bookingList}">
                    <%
                        com.diza.model.Booking booking = (com.diza.model.Booking) pageContext.getAttribute("booking");
                        java.time.LocalDateTime bookingDate = booking.getBookingDate();
                        String formattedDate = bookingDate.getDayOfMonth() + " " + 
                            bookingDate.getMonth().toString().substring(0, 3) + " " + bookingDate.getYear() + " &nbsp;|&nbsp; " +
                            String.format("%02d:%02d", bookingDate.getHour(), bookingDate.getMinute());
                        pageContext.setAttribute("formattedDate", formattedDate);
                    %>
                    <div class="booking-section">
                        <div class="ticket-header">
                            <span class="booking-id">Booking ID: #BK-${booking.id}</span>
                            <span class="status-badge status-${booking.status == 'confirmed' ? 'confirmed' : 'past'}">${booking.status}</span>
                        </div>
                        
                        <div class="ticket-body">
                            <div class="ticket-details">
                                <h3>${booking.eventTitle}</h3>
                                <div class="ticket-meta" style="margin-top: 8px;">
                                    <i class="far fa-calendar-alt"></i> ${formattedDate}
                                </div>
                                <div class="ticket-meta">
                                    <i class="fas fa-ticket-alt"></i> ${booking.quantity}x Ticket<c:if test="${booking.quantity > 1}">s</c:if>
                                </div>
                            </div>
                            <div class="ticket-price-block" style="text-align: right;">
                                <div style="font-size: 12px; color: #888;">Total Paid</div>
                                <div style="font-size: 20px; font-weight: bold; color: #2e7d32;">RM <fmt:formatNumber value="${booking.totalPrice}" minFractionDigits="2" maxFractionDigits="2" /></div>
                            </div>
                        </div>

                        <div class="ticket-footer">
                            <div style="font-size: 13px; color: #666;">
                                <i class="fas fa-check-circle" style="color: #2e7d32;"></i> Payment Successful via ${not empty booking.paymentMethod ? booking.paymentMethod : 'N/A'}
                            </div>
                            <div>
                                <button class="btn-buy" style="background: transparent; border: 1px solid #333;">Download Invoice</button>
                                <button class="btn-primary" style="margin-left: 10px;">View QR Code</button>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div style="text-align: center; padding: 60px 20px; color: #666;">
                    <i class="fas fa-ticket-alt" style="font-size: 48px; margin-bottom: 20px; opacity: 0.3;"></i>
                    <p style="font-size: 18px;">No booking history found.</p>
                    <a href="events.jsp" class="btn-primary" style="margin-top: 20px; display: inline-block;">Browse Events</a>
                </div>
            </c:otherwise>
        </c:choose>

    </div>

    <footer>
        <div class="container footer-content">
            <div class="footer-col brand-col">
                <img src="images/DIZAET_LogoWhite.png" alt="DIZA Event Ticket" class="footer-logo">
                <p>Your one-stop platform for all event ticketing needs.</p>
            </div>
            <div class="footer-col contact-col">
                <h4>Contact Us</h4>
                <div class="contact-details">
                    <p><b>Hotline:</b> <br> +60 16-262 4834</p>
                    <p><b>Email:</b> <br> support@grab.uitm.edu.my</p>
                </div>
            </div>
            <div class="footer-col">
                <h4>Follow Us</h4>
                <div class="footer-social">
                    <a href="#"><i class="fab fa-facebook"></i></a>
                    <a href="#"><i class="fab fa-twitter"></i></a>
                    <a href="#"><i class="fab fa-instagram"></i></a>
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
            menu.classList.toggle("show");
        }
        window.onclick = function(event) {
            if (!event.target.closest('.user-dropdown')) {
                document.getElementById("userMenu").classList.remove("show");
            }
        }
    </script>
</body>
</html>