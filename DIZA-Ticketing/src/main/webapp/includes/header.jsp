<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    // Check if user is logged in
    com.diza.model.User headerUser = (com.diza.model.User) session.getAttribute("user");
%>
<header class="navbar">
    <div class="container nav-container">
        <a href="index.jsp" class="logo">
            <img src="images/DIZAET_Logo.png" alt="DIZA Event Ticket">
        </a>

        <div class="search-bar" style="margin: 0 20px;">
            <input type="text" placeholder="Search for events, concerts, activities...">
            <button><i class="fas fa-search"></i></button>
        </div>

        <nav class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="events.jsp">Events</a>
            <a href="about.jsp">About Us</a>
            <a href="help.jsp">Help</a>
        </nav>

        <div class="auth-buttons">
            <% if (headerUser != null) { %>
                <!-- User is logged in - show dropdown -->
                <div class="user-profile-menu" style="position: relative;">
                    <button class="user-btn" onclick="toggleHeaderDropdown(event)" style="display: flex; align-items: center; gap: 8px; background: none; border: none; cursor: pointer; padding: 8px 12px;">
                        <div class="user-avatar" style="width: 32px; height: 32px; border-radius: 50%; background: #e0e0e0; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 14px;">
                            <%= headerUser.getFirstName().charAt(0) %><%= headerUser.getLastName().charAt(0) %>
                        </div>
                        <span style="color: #333; font-weight: 500; font-size: 14px;"><%= headerUser.getFirstName() %></span>
                        <i class="fas fa-chevron-down" style="font-size: 12px; color: #888;"></i>
                    </button>
                    <div class="dropdown-menu" id="headerDropdown" style="display: none; position: absolute; top: 100%; right: 0; background: white; border: 1px solid #ddd; border-radius: 4px; min-width: 180px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); z-index: 1000;">
                        <div style="padding: 12px 16px; border-bottom: 1px solid #eee; font-size: 12px; color: #666;">
                            Logged in as <%= headerUser.getRole().toUpperCase() %>
                        </div>
                        <a href="<%= "admin".equals(headerUser.getRole()) ? "admin-profile-view.jsp" : "organizer".equals(headerUser.getRole()) ? "organizer-profile-view.jsp" : "attendee-profile-view.jsp" %>" 
                           style="display: block; padding: 10px 16px; color: #333; text-decoration: none; border-bottom: 1px solid #eee; transition: background 0.2s;">
                            <i class="fas fa-user"></i> My Profile
                        </a>
                        <% if (!"admin".equals(headerUser.getRole())) { %>
                        <a href="tickets.jsp" style="display: block; padding: 10px 16px; color: #333; text-decoration: none; border-bottom: 1px solid #eee; transition: background 0.2s;">
                            <i class="fas fa-ticket-alt"></i> My Tickets
                        </a>
                        <% } %>
                        <a href="LogoutServlet" style="display: block; padding: 10px 16px; color: #d9534f; text-decoration: none; transition: background 0.2s;">
                            <i class="fas fa-sign-out-alt"></i> Logout
                        </a>
                    </div>
                </div>
            <% } else { %>
                <!-- User is not logged in -->
                <a href="login.jsp" class="btn-login">Log In</a>
                <a href="register.jsp" class="btn-register">Register</a>
            <% } %>
        </div>
    </div>
</header>

<script>
function toggleHeaderDropdown(event) {
    event.stopPropagation();
    var dropdown = document.getElementById('headerDropdown');
    if (dropdown) {
        dropdown.style.display = dropdown.style.display === 'none' ? 'block' : 'none';
    }
}

// Close dropdown when clicking outside
document.addEventListener('click', function(event) {
    var dropdown = document.getElementById('headerDropdown');
    if (dropdown && !event.target.closest('.user-profile-menu')) {
        dropdown.style.display = 'none';
    }
});
</script>
