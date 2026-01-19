<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    // Check if user is already logged in
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    if (user != null) {
        // Redirect to appropriate dashboard based on role
        if ("admin".equals(user.getRole())) {
            response.sendRedirect("admin-dashboard.jsp");
        } else if ("organizer".equals(user.getRole())) {
            response.sendRedirect("organizer-dashboard.jsp");
        } else if ("attendee".equals(user.getRole())) {
            response.sendRedirect("attendee-dashboard.jsp");
        }
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DIZA Event Ticket | Login</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

</head>
<body>
    <header class="navbar">
        <div class="container nav-container">
            <a href="index.jsp" class="logo">
                <img src="images/DIZAET_Logo.png" alt="DIZA Event Ticket">
            </a>

            <nav class="nav-links">
                <a href="index.jsp">Home</a>
                <a href="events.jsp">Events</a>
                <a href="about.jsp">About Us</a>
                <a href="help.jsp">Help</a>
            </nav>

            <div class="auth-buttons">
                <a href="login.jsp" class="btn-login">Log In</a>
                <a href="register.jsp" class="btn-register">Register</a>
            </div>
        </div>
    </header>

    <section class="auth-section">
        <div class="auth-container">
            <div class="auth-card">
                <div class="auth-header">
                    <h2>WELCOME BACK</h2>
                    <p>Please log in to access your dashboard.</p>
                </div>

                <!-- Error/Success Messages -->
                <c:if test="${not empty param.error}">
                    <div class="alert alert-error" style="margin-bottom: 20px;">
                        <i class="fas fa-exclamation-circle"></i>
                        <c:choose>
                            <c:when test="${param.error eq 'invalid'}">Invalid username or password.</c:when>
                            <c:when test="${param.error eq 'required'}">Please fill in all required fields.</c:when>
                            <c:when test="${param.error eq 'role'}">Please select a login role.</c:when>
                            <c:otherwise>An error occurred. Please try again.</c:otherwise>
                        </c:choose>
                    </div>
                </c:if>
                <c:if test="${not empty param.success}">
                    <div class="alert alert-success" style="margin-bottom: 20px;">
                        <i class="fas fa-check-circle"></i>
                        ${param.success}
                    </div>
                </c:if>

                <form action="LoginServlet" method="POST">
                    
                    <div class="user-type-selector">
                        <label class="role-label">Login As:</label>
                        <div class="radio-group">
                            <label class="radio-option">
                                <input type="radio" name="role" value="attendee" checked>
                                <span>Attendee</span>
                            </label>
                            <label class="radio-option">
                                <input type="radio" name="role" value="organizer">
                                <span>Organizer</span>
                            </label>
                            <label class="radio-option">
                                <input type="radio" name="role" value="admin">
                                <span>Admin</span>
                            </label>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="username">Username</label>
                        <div class="input-icon-wrapper">
                            <i class="fas fa-user input-icon"></i>
                            <input type="text" id="username" name="username" placeholder="Enter Username" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="password">Password</label>
                        <div class="input-icon-wrapper password-wrapper">
                            <i class="fas fa-lock input-icon"></i> <input type="password" id="password" name="password" placeholder="Enter Password" required>
                            <i class="fas fa-eye toggle-password"></i> </div>
                    </div>

                    <div class="form-actions">
                        <a href="#support" class="forgot-password">Forgot Password?</a>
                    </div>

                    <button type="submit" class="btn-auth-submit">LOGIN</button>
                </form>

                <div class="auth-footer">
                    <p>Don't have an account? <a href="register.jsp" class="link-highlight">Create New Account</a></p>
                </div>
            </div>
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

</body>
</html>