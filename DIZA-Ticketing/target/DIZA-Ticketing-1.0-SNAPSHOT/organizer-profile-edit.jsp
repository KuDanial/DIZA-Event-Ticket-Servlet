<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    com.diza.model.User user = (com.diza.model.User) session.getAttribute("user");
    if (user == null || !"organizer".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    request.setAttribute("currentUser", user);
    
    // Get organizer profile
    com.diza.dao.OrganizerDAO orgDAO = new com.diza.dao.OrganizerDAO();
    com.diza.model.OrganizerProfile orgProfile = orgDAO.getProfileByUserId(user.getId());
    request.setAttribute("orgProfile", orgProfile);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Profile - Organizer</title>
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
                <li><a href="organizer-dashboard.jsp"><i class="fas fa-home"></i> Dashboard</a></li>
                <li class="menu-header">My Events</li>
                <li><a href="organizer-events-addNew.jsp"><i class="fas fa-plus-circle"></i> Create New Event</a></li>
                <li><a href="organizer-events.jsp"><i class="fas fa-calendar-alt"></i> My Events List</a></li>
                <li class="menu-header">Account</li>
                <li class="active"><a href="organizer-profile-view.jsp"><i class="fas fa-user-cog"></i> Org Profile</a></li>
            </ul>
        </aside>

        <main class="main-content">
            <header class="top-bar">
                <div class="page-title"><h1>Edit Profile</h1></div>
            </header>

            <div class="content-padding">
                <div class="card card-padded">
                    <div class="card-header">
                        <h3>Update Information</h3>
                    </div>
                    
                    <form action="ProfileServlet" method="POST" class="org-form">
                        <input type="hidden" name="action" value="updateOrganizerProfile">
                        <c:if test="${not empty param.error}">
                            <div style="background-color: #f8d7da; color: #721c24; padding: 12px 20px; border-radius: 4px; margin-bottom: 20px;">
                                <i class="fas fa-exclamation-circle"></i> ${param.error}
                            </div>
                        </c:if>
                        <c:if test="${not empty param.success}">
                            <div style="background-color: #d4edda; color: #155724; padding: 12px 20px; border-radius: 4px; margin-bottom: 20px;">
                                <i class="fas fa-check-circle"></i> Profile updated successfully!
                            </div>
                        </c:if>
                        
                        <div class="form-section-title">Personal Information</div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label>First Name <span>*</span></label>
                                <input type="text" name="firstName" value="${currentUser.firstName}" class="form-input" required>
                            </div>
                            <div class="form-group">
                                <label>Last Name <span>*</span></label>
                                <input type="text" name="lastName" value="${currentUser.lastName}" class="form-input" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Username (Read Only)</label>
                                <input type="text" name="username" value="${currentUser.username}" class="form-input" readonly style="background:#f9f9f9; color:#777;">
                            </div>
                            <div class="form-group">
                                <label>Gender <span>*</span></label>
                                <select name="gender" class="form-select">
                                    <option value="Male" ${currentUser.gender == 'Male' ? 'selected' : ''}>Male</option>
                                    <option value="Female" ${currentUser.gender == 'Female' ? 'selected' : ''}>Female</option>
                                    <option value="Other" ${currentUser.gender == 'Other' ? 'selected' : ''}>Other</option>
                                </select>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Email Address <span>*</span></label>
                                <input type="email" value="${currentUser.email}" class="form-input" readonly style="background-color: #f9f9f9;">
                            </div>
                            <div class="form-group">
                                <label>Phone Number <span>*</span></label>
                                <input type="tel" name="phoneNumber" value="${not empty currentUser.phoneNumber ? currentUser.phoneNumber : ''}" class="form-input" required>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Address</label>
                            <input type="text" name="address" value="${not empty currentUser.address ? currentUser.address : ''}" class="form-input">
                        </div>

                        <div class="form-section-title">Organization Details</div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Company Name <span>*</span></label>
                                <input type="text" name="companyName" value="${not empty orgProfile.companyName ? orgProfile.companyName : ''}" class="form-input" required>
                            </div>
                            <div class="form-group">
                                <label>Business Phone <span>*</span></label>
                                <input type="tel" name="businessPhone" value="${not empty orgProfile.businessPhone ? orgProfile.businessPhone : ''}" class="form-input" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Business Email</label>
                                <input type="email" name="businessEmail" value="${not empty orgProfile.businessEmail ? orgProfile.businessEmail : ''}" class="form-input">
                            </div>
                            <div class="form-group">
                                <label>Website URL</label>
                                <input type="url" name="websiteUrl" value="${not empty orgProfile.websiteUrl ? orgProfile.websiteUrl : ''}" class="form-input">
                            </div>
                        </div>

                        <div class="form-group">
                            <label>About Description</label>
                            <textarea name="aboutDescription" class="form-textarea">${not empty orgProfile.aboutDescription ? orgProfile.aboutDescription : ''}</textarea>
                        </div>

                        <div class="form-actions">
                            <a href="organizer-profile-view.jsp" class="btn-cancel">Cancel</a>
                            <button type="submit" class="btn-primary"><i class="fas fa-check"></i> Save Changes</button>
                        </div>
                    </form>
                </div>
            </div>
        </main>
    </div>
</body>
</html>