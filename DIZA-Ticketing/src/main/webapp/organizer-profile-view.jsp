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
    <title>My Profile - Organizer</title>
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
                <li class="active"><a href="organizer-profile.jsp"><i class="fas fa-user-cog"></i> Org Profile</a></li>
            </ul>
        </aside>

        <main class="main-content">
            <header class="top-bar">
                <div class="page-title"><h1>My Profile</h1></div>
            </header>

            <div class="content-padding">
                <div class="profile-container">
                    
                    <div class="card profile-card card-padded">
                        <div class="profile-img-container">
                            <img src="images/stockPFP.png" alt="Organizer Avatar">
                        </div>
                        <h2>${currentUser.firstName} ${currentUser.lastName}</h2>
                        <p class="role-text">Organizer</p>
                        <p class="email-text">${currentUser.email}</p>
                        <div class="profile-meta">
                            <span><i class="fas fa-briefcase"></i> ${not empty orgProfile.companyName ? orgProfile.companyName : 'Not set'}</span>
                        </div>
                    </div>

                    <div class="card card-padded">
                        <div class="card-header">
                            <h3>Account Details</h3>
                            <a href="organizer-profile-edit.jsp" class="btn-primary" style="font-size:12px;">
                                <i class="fas fa-pen"></i> Edit Profile
                            </a>
                        </div>
                        
                        <div class="section-header">Personal Information</div>

                        <div class="form-row">
                            <div class="form-group">
                                <div class="view-label">First Name</div>
                                <div class="view-value">${currentUser.firstName}</div>
                            </div>
                            <div class="form-group">
                                <div class="view-label">Last Name</div>
                                <div class="view-value">${currentUser.lastName}</div>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <div class="view-label">Username</div>
                                <div class="view-value">${currentUser.username}</div>
                            </div>
                            <div class="form-group">
                                <div class="view-label">Gender</div>
                                <div class="view-value">${not empty currentUser.gender ? currentUser.gender : 'Not specified'}</div>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <div class="view-label">Email Address</div>
                                <div class="view-value">${currentUser.email}</div>
                            </div>
                            <div class="form-group">
                                <div class="view-label">Phone Number</div>
                                <div class="view-value">${not empty currentUser.phoneNumber ? currentUser.phoneNumber : 'Not specified'}</div>
                            </div>
                        </div>

                        <div class="form-group">
                            <div class="view-label">Address</div>
                            <div class="view-value">${not empty currentUser.address ? currentUser.address : 'Not specified'}</div>
                        </div>

                        <div class="section-header">Organization Details</div>

                        <div class="form-row">
                            <div class="form-group">
                                <div class="view-label">Company Name</div>
                                <div class="view-value">${not empty orgProfile.companyName ? orgProfile.companyName : 'Not set'}</div>
                            </div>
                            <div class="form-group">
                                <div class="view-label">Business Phone</div>
                                <div class="view-value">${not empty orgProfile.businessPhone ? orgProfile.businessPhone : 'Not set'}</div>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <div class="view-label">Business Email</div>
                                <div class="view-value">${not empty orgProfile.businessEmail ? orgProfile.businessEmail : 'Not set'}</div>
                            </div>
                            <div class="form-group">
                                <div class="view-label">Website</div>
                                <div class="view-value">
                                    <c:choose>
                                        <c:when test="${not empty orgProfile.websiteUrl}">
                                            <a href="${orgProfile.websiteUrl}" target="_blank" style="color:#4834d4;">${orgProfile.websiteUrl}</a>
                                        </c:when>
                                        <c:otherwise>Not set</c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <div class="view-label">About</div>
                            <div class="view-value">${not empty orgProfile.aboutDescription ? orgProfile.aboutDescription : 'Not set'}</div>
                        </div>
                    </div>

                </div>
            </div>
        </main>
    </div>
</body>
</html>