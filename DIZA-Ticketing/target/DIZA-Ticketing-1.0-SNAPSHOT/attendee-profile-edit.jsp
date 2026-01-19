<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    if (user == null || !"attendee".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    request.setAttribute("currentUser", user);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Profile | DIZA Event Ticket</title>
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
                    <a href="tickets.jsp" class="dropdown-item"><i class="fas fa-ticket-alt"></i> My Ticket History</a>
                    <div class="dropdown-divider"></div>
                    <a href="LogoutServlet" class="dropdown-item logout-item"><i class="fas fa-sign-out-alt"></i> Logout</a>
                </div>
            </div>
        </div>
    </header>

    <div class="container single-box-container">
        <div class="main-card">
            
            <div class="card-sidebar" style="justify-content: flex-start; padding-top: 50px;">
                <div style="font-size: 50px; color: #FFC107; margin-bottom: 15px;">
                    <i class="fas fa-user-edit"></i>
                </div>
                <div class="profile-username" style="font-size: 20px;">${currentUser.firstName} ${currentUser.lastName}</div>
                <p style="color: #888; font-size: 14px; margin-top: 5px;">Edit Mode</p>
            </div>

            <div class="card-content">
                
                <div class="form-body">
                    <div class="card-header-flex">
                        <h1>Edit Information</h1>
                        <div class="action-links">
                            <a href="attendee-profile-view.jsp" class="cancel-link">Cancel</a>
                        </div>
                    </div>

                    <form action="ProfileServlet" method="POST">
                        <input type="hidden" name="action" value="updateAttendeeProfile">
                        <c:if test="${not empty param.error}">
                            <div class="alert alert-danger">
                                <i class="fas fa-exclamation-circle"></i> ${param.error}
                            </div>
                        </c:if>
                        <c:if test="${not empty param.success}">
                            <div class="alert alert-success">
                                <i class="fas fa-check-circle"></i> Profile updated successfully!
                            </div>
                        </c:if>
                        
                        <div class="form-grid">
                            <div class="form-group">
                                <label>First Name</label>
                                <div class="input-icon-wrapper">
                                    <i class="fas fa-user input-icon"></i>
                                    <input type="text" name="firstName" value="${currentUser.firstName}" required>
                                </div>
                            </div>
                            <div class="form-group">
                                <label>Last Name</label>
                                <div class="input-icon-wrapper">
                                    <i class="fas fa-user input-icon"></i>
                                    <input type="text" name="lastName" value="${currentUser.lastName}" required>
                                </div>
                            </div>
                        </div>

                        <div class="form-grid">
                            <div class="form-group">
                                <label>Username (Read Only)</label>
                                <div class="input-icon-wrapper">
                                    <i class="fas fa-id-badge input-icon"></i>
                                    <input type="text" name="username" value="${currentUser.username}" readonly style="background-color: #eee; cursor: not-allowed;">
                                </div>
                            </div>
                            <div class="form-group">
                                <label>Gender</label>
                                <div class="input-icon-wrapper">
                                    <i class="fas fa-venus-mars input-icon"></i>
                                    <select name="gender">
                                        <option value="Male" ${currentUser.gender == 'Male' ? 'selected' : ''}>Male</option>
                                        <option value="Female" ${currentUser.gender == 'Female' ? 'selected' : ''}>Female</option>
                                        <option value="Other" ${currentUser.gender == 'Other' ? 'selected' : ''}>Other</option>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <div class="form-grid">
                            <div class="form-group">
                                <label>Email Address</label>
                                <div class="input-icon-wrapper">
                                    <i class="fas fa-envelope input-icon"></i>
                                    <input type="email" name="email" value="${currentUser.email}" readonly style="background-color: #f9f9f9;">
                                </div>
                            </div>
                            <div class="form-group">
                                <label>Phone Number</label>
                                <div class="input-icon-wrapper">
                                    <i class="fas fa-phone input-icon"></i>
                                    <input type="tel" name="phoneNumber" value="${not empty currentUser.phoneNumber ? currentUser.phoneNumber : ''}">
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Registered Address</label>
                            <div class="input-icon-wrapper">
                                <i class="fas fa-map-marker-alt input-icon"></i>
                                <input type="text" name="address" value="${not empty currentUser.address ? currentUser.address : ''}">
                            </div>
                        </div>

                        <div style="margin: 30px 0 20px 0; border-top: 1px solid #eee; padding-top: 20px;">
                            <h3 style="font-size: 16px; margin-bottom: 15px; color: #333;"><i class="fas fa-lock"></i> Change Password</h3>
                            <div class="form-grid">
                                <div class="form-group">
                                    <label>New Password</label>
                                    <div class="input-icon-wrapper">
                                        <i class="fas fa-key input-icon"></i>
                                        <input type="password" name="new_password" placeholder="Leave blank to keep current">
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label>Confirm Password</label>
                                    <div class="input-icon-wrapper">
                                        <i class="fas fa-check-circle input-icon"></i>
                                        <input type="password" name="confirm_password" placeholder="Confirm new password">
                                    </div>
                                </div>
                            </div>
                        </div>

                        <button type="submit" class="btn-bottom-update">Save Changes</button>

                    </form>
                </div>
            </div>
        </div>
    </div>

    <footer>
        <div class="container footer-content">
            <div class="footer-col brand-col">
                <img src="images/DIZAET_LogoWhite.png" alt="DIZA Event Ticket" class="footer-logo">
                <p style="font-size: 12px; text-transform: uppercase; letter-spacing: 1px; color: #666; margin-bottom: 8px;"> In Collaboration With </p>
                <div style="display: flex; align-items: center; gap: 15px;">
                        <img src="images/LOGO UiTM OUTLINE 3 (WHITE).png" alt="UiTM" style="height: 40px; opacity: 0.8;">
                        <span style="color:#555;">|</span>
                        <img src="images/Google-Gemini-White-Logo.png" alt="Gemini" style="height: 40px; opacity: 0.8;">
                </div>
                <p>Your one-stop platform for all event ticketing needs.</p>
            </div>
            <div class="footer-col contact-col">
                <h4>Contact Us</h4>
                <div class="contact-details">
                    <p><b>Hotline:</b> <br> +60 16-262 4834 / +60 11-6551 3006</p>
                    <p><b>Email:</b> <br> support@grab.uitm.edu.my</p>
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