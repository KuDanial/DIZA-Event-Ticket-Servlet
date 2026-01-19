<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DIZA Event Ticket | Support</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>

    <%
        com.diza.model.User currentUser = (com.diza.model.User) session.getAttribute("user");
        request.setAttribute("currentUser", currentUser);
    %>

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
                <a href="events.jsp">Events</a>
                <a href="about.jsp">About Us</a>
                <a href="help.jsp" class="active">Help</a>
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
    <section class="support-hero">
        <h1>How can we help you?</h1>
        <p>Search our knowledge base or select a category below.</p>
        
        <div class="support-search-container">
            <i class="fas fa-search"></i>
            <input type="text" placeholder="Search for answers...">
        </div>
    </section>

    <div class="support-content-wrapper">
        <div class="support-grid">
            <a href="#" class="support-card">
                <i class="fas fa-ticket-alt"></i>
                <h3>Tickets & Bookings</h3>
                <p>Track your purchase, request refunds, or fix issues with event entry tickets.</p>
            </a>

            <a href="#" class="support-card">
                <i class="fas fa-user-shield"></i>
                <h3>Account Support</h3>
                <p>Manage your login details, reset passwords, and update your personal info.</p>
            </a>

            <a href="#" class="support-card">
                <i class="fas fa-calendar-check"></i>
                <h3>Event Organizers</h3>
                <p>Access tools for creating events, managing sales, and viewing analytics.</p>
            </a>
        </div>
    </div>

    <section class="faq-section">
        <div class="faq-container">
            <div class="faq-header">
                <h2>Frequently Asked Questions</h2>
                <p>Quick answers to common questions about DIZA Event Ticket.</p>
            </div>

            <div class="faq-item">
                <div class="faq-question">
                    <span>How do I create an account?</span>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    <p>Click on the "Register" button at the top right corner. You can choose to register as an <b>Attendee</b> to buy tickets or an <b>Organizer</b> to host your own events.</p>
                </div>
            </div>

            <div class="faq-item">
                <div class="faq-question">
                    <span>Can I get a refund for my ticket?</span>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    <p>Refund policies depend on the specific event organizer. Generally, tickets are non-refundable unless the event is cancelled. Please check the specific event details page.</p>
                </div>
            </div>

            <div class="faq-item">
                <div class="faq-question">
                    <span>How do I download my ticket?</span>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    <p>Once you have purchased a ticket, log in to your account and go to your <b>Dashboard</b>. You will find a "My Tickets" section where you can download the PDF or view the QR code.</p>
                </div>
            </div>

            <div class="faq-item">
                <div class="faq-question">
                    <span>I am an Organizer. How do I get verified?</span>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    <p>After registering as an organizer, you must submit your organization details in the profile settings. Our Admin team will review your application within 24-48 hours.</p>
                </div>
            </div>

            <div class="faq-item">
                <div class="faq-question">
                    <span>I forgot my password. What should I do?</span>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    <p>Go to the Login page and click "Forgot Password?". Enter your registered email address, and we will send you a link to reset your password.</p>
                </div>
            </div>
        </div>
    </section>

    <section class="contact-section">
        <div class="contact-container">
            <h2>Still need help?</h2>
            <p>Send us a message and we'll get back to you shortly.</p>
            
            <form class="contact-form">
                <div class="form-group">
                    <label>Your Email</label>
                    <input type="email" class="form-control" placeholder="name@example.com">
                </div>
                <div class="form-group">
                    <label>Subject</label>
                    <input type="text" class="form-control" placeholder="Brief summary of issue">
                </div>
                <div class="form-group">
                    <label>Message</label>
                    <textarea class="form-control" placeholder="Describe your issue in detail..."></textarea>
                </div>
                <button type="submit" class="btn-auth-submit" style="width: 200px;">Send Message</button>
            </form>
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
        const faqQuestions = document.querySelectorAll('.faq-question');

        faqQuestions.forEach(question => {
            question.addEventListener('click', () => {
                const item = question.parentElement;
                
                // Toggle the active class
                item.classList.toggle('active');

                // Optional: Close others when one opens
                /*
                document.querySelectorAll('.faq-item').forEach(otherItem => {
                    if (otherItem !== item) {
                        otherItem.classList.remove('active');
                    }
                });
                */
            });
        });
    </script>

</body>
</html>