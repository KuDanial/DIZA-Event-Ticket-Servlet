# DIZA Event Ticket (DIZAET)

A comprehensive web-based event ticketing platform developed for university students and organizers. Built in collaboration between **UiTM** and **Grab**.

## Overview

DIZA Event Ticket is designed to streamline the event ticketing process for campus events, eliminating long queues and manual booking hassles. The platform provides a secure, fast, and user-friendly solution for event management and ticket purchasing.

## Features

### For Attendees
- Browse and search for published events
- View event details (date, venue, price, capacity)
- Purchase tickets securely
- View ticket history and manage bookings
- Track booking status (confirmed/past)
- Download and view QR codes for tickets
- Update personal profile information

### For Organizers
- Create and manage events
- Publish events for public viewing
- Draft events before publishing
- Track event statistics
- View attendee information
- Manage ticket sales
- Update organizer profile and company details

### For Administrators
- Manage all user accounts (admins, organizers, attendees)
- Monitor system activity
- View and manage events
- Delete problematic users or events
- User role management
- System settings and configuration

## Technology Stack

### Backend
- **Language**: Java
- **Framework**: Jakarta EE (formerly Java EE)
- **Servlet**: Jakarta Servlet 6.0
- **Build Tool**: Maven
- **Database**: MySQL/MariaDB
- **Server**: Apache Tomcat 11.0.13

### Frontend
- **HTML5** & **CSS3**
- **JavaScript** (ES6+)
- **JSTL** (JavaServer Pages Standard Tag Library)
- **Font Awesome** Icons (6.0.0)
- **UI Framework**: Custom dashboard CSS

### Database
- MySQL/MariaDB with JDBC connection pooling
- Prepared Statements for SQL injection prevention
- Transaction support for critical operations

## Project Structure

```
DIZA-Ticketing/
├── src/
│   └── main/
│       ├── java/com/diza/
│       │   ├── controller/          # Servlets handling business logic
│       │   │   ├── LoginServlet
│       │   │   ├── RegisterServlet
│       │   │   ├── ProfileServlet
│       │   │   ├── BookingServlet
│       │   │   ├── OrganizerEventServlet
│       │   │   ├── AdminEventServlet
│       │   │   ├── OrganizerManagementServlet
│       │   │   ├── AdminManagementServlet
│       │   │   ├── AttendeeManagementServlet
│       │   │   └── EventManagementServlet
│       │   ├── dao/                 # Data Access Objects
│       │   │   ├── UserDAO
│       │   │   ├── EventDAO
│       │   │   ├── OrganizerDAO
│       │   │   ├── BookingDAO
│       │   │   └── DBConnection
│       │   ├── model/               # Data models
│       │   │   ├── User
│       │   │   ├── Event
│       │   │   ├── Booking
│       │   │   ├── OrganizerProfile
│       │   │   └── Payment
│       │   └── util/                # Utility classes
│       │       ├── PasswordUtil      # Password hashing
│       │       └── DBConnection      # Connection pooling
│       └── webapp/
│           ├── index.jsp            # Public home page
│           ├── attendee-dashboard.jsp
│           ├── organizer-dashboard.jsp
│           ├── admin-dashboard.jsp
│           ├── about.jsp
│           ├── help.jsp
│           ├── booking.jsp
│           ├── tickets.jsp
│           ├── login.jsp
│           ├── register.jsp
│           ├── manage-*.jsp         # Admin management pages
│           ├── profile-*.jsp        # Profile views and edits
│           ├── includes/            # Reusable components
│           │   └── header.jsp       # Navbar with dropdown menu
│           ├── images/              # Static assets
│           └── style*.css           # Stylesheets
├── pom.xml                          # Maven configuration
├── nb-configuration.xml             # NetBeans config
└── README.md                        # This file
```

## Key Pages and Their Purposes

### Public Pages
- **index.jsp** - Public home page with event listings (logged out users)
- **about.jsp** - About the platform and team information
- **help.jsp** - FAQ and support documentation
- **login.jsp** - User authentication
- **register.jsp** - New user registration (attendee/organizer)

### Attendee Pages
- **attendee-dashboard.jsp** - Attendee home with event listings
- **attendee-profile-view.jsp** - View personal profile
- **attendee-profile-edit.jsp** - Edit profile information
- **tickets.jsp** - View ticket history and bookings
- **booking.jsp** - Checkout page for purchasing tickets

### Organizer Pages
- **organizer-dashboard.jsp** - Event stats and personal events
- **organizer-profile-view.jsp** - View company details
- **organizer-profile-edit.jsp** - Edit company profile
- **organizer-events.jsp** - List organizer's events
- **organizer-events-addNew.jsp** - Create new event
- **organizer-events-edit.jsp** - Edit event details

### Admin Pages
- **admin-dashboard.jsp** - System overview and statistics
- **admin-profile-view.jsp** - View admin details
- **admin-profile-edit.jsp** - Edit admin profile
- **manage-attendees.jsp** - View, edit, delete attendees
- **manage-organizers.jsp** - View, edit, delete organizers
- **manage-admins.jsp** - View, edit, delete other admins
- **manage-events.jsp** - View, edit, delete all events

## Setup and Installation

### Prerequisites
- Java Development Kit (JDK) 11 or higher
- Maven 3.6+
- MySQL/MariaDB 5.7+
- Apache Tomcat 11.0+

### Database Setup

1. Create a new MySQL database:
```sql
CREATE DATABASE diza_ticketing CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE diza_ticketing;
```

2. Run the database schema (if provided) or create tables:
```sql
-- Tables: users, events, bookings, organizer_details, etc.
```

### Project Configuration

1. Update database connection in `src/main/java/com/diza/util/DBConnection.java`:
```java
private static final String URL = "jdbc:mysql://localhost:3306/diza_ticketing";
private static final String USER = "root";
private static final String PASSWORD = "your_password";
```

2. Build the project:
```bash
mvn clean package
```

3. Deploy to Tomcat:
```bash
cp target/DIZA-Ticketing-1.0-SNAPSHOT.war $CATALINA_HOME/webapps/
```

4. Start Tomcat and access the application:
```
http://localhost:8080/DIZA-Ticketing/
```

## User Roles and Permissions

### Attendee
- Browse published events
- Purchase tickets
- View booking history
- Manage personal profile
- Download tickets

### Organizer
- Create and publish events
- Manage event details
- View event statistics
- Update company profile
- Track ticket sales

### Admin
- Full system access
- Manage all users
- Create/delete events
- Monitor platform activity
- System configuration

## Recent Updates (v1.0)

### Bug Fixes
- ✅ Fixed JSP compilation errors in manage-organizers.jsp
- ✅ Fixed gender and address field saving to database
- ✅ Fixed booking redirect to go directly to ticket history
- ✅ Removed hardcoded image references from event listings
- ✅ Fixed admin role selection (all admins set as Super Admin)

### Features Added
- ✅ Consistent dropdown menu across all pages
- ✅ Delete functionality for admins, organizers, attendees, and events
- ✅ Real-time dashboard statistics from database
- ✅ Improved profile management with all user fields

### Database Enhancements
- ✅ UserDAO.deleteUser() method for user deletion
- ✅ OrganizerDAO.deleteOrganizerProfile() for cascade deletion
- ✅ EventDAO.deleteEvent() for event removal
- ✅ Enhanced UserDAO.updateUser() with gender field support

### Page Improvements
- ✅ Rewritten manage-organizers.jsp with proper Java scriptlets
- ✅ Added delete forms to all management pages with confirmation
- ✅ Added navbar with user dropdown to about.jsp and help.jsp
- ✅ Updated manage-admins-view.jsp with complete admin details
- ✅ Removed event images from attendee-dashboard.jsp, booking.jsp, and tickets.jsp

## API Endpoints (Servlets)

### Authentication
- `POST /LoginServlet` - User login
- `POST /RegisterServlet` - User registration
- `GET /LogoutServlet` - User logout

### Profile Management
- `GET /ProfileServlet` - View profile
- `POST /ProfileServlet` - Update profile (updateAttendeeProfile, updateOrganizerProfile, updateAdminProfile)

### Events
- `GET /OrganizerEventServlet` - View organizer's events
- `POST /OrganizerEventServlet` - Create/update organizer event
- `POST /AdminEventServlet` - Admin manage events
- `POST /EventManagementServlet?action=delete` - Delete event

### Bookings
- `GET /BookingServlet` - View ticket history
- `POST /BookingServlet` - Create booking (purchase ticket)

### User Management
- `POST /OrganizerManagementServlet?action=delete` - Delete organizer
- `POST /AdminManagementServlet?action=delete` - Delete admin
- `POST /AttendeeManagementServlet?action=delete` - Delete attendee

## Security Features

- **Password Hashing**: BCrypt-style hashing with salt
- **SQL Injection Prevention**: Prepared statements for all database queries
- **Session Management**: Session-based authentication with role verification
- **CSRF Protection**: Hidden action parameters in forms
- **Confirmation Dialogs**: Delete operations require user confirmation

## Performance Optimization

- Database connection pooling
- Indexed queries for frequently accessed data
- Lazy loading of organizer profiles
- Efficient pagination (structure in place)
- Minified CSS and JavaScript assets

## Troubleshooting

### JSP Compilation Errors
If you encounter JSP compilation errors:
1. Clear the Tomcat work directory: `rm -rf $CATALINA_HOME/work/Catalina/`
2. Clean Maven cache: `mvn clean`
3. Rebuild the project: `mvn package`

### Database Connection Issues
- Verify MySQL is running
- Check database credentials in DBConnection.java
- Ensure database and tables exist
- Verify MySQL JDBC driver is in classpath

### 404 Errors on Form Submission
- Verify servlet mapping matches form action
- Check WebServlet annotation in servlet class
- Ensure servlet is compiled and deployed

## Testing

### Manual Testing Checklist
- [ ] User registration (attendee/organizer)
- [ ] User login and session management
- [ ] Event creation by organizer
- [ ] Event publishing and listing
- [ ] Ticket purchase and booking
- [ ] Profile update for all user types
- [ ] Admin user management (CRUD)
- [ ] Event deletion
- [ ] Logout functionality

### Test Users
```
Admin:
  Username: admin
  Password: admin123

Organizer:
  Username: organizer1
  Password: pass123

Attendee:
  Username: attendee1
  Password: pass123
```

## Future Enhancements

- [ ] Email notifications for bookings
- [ ] QR code scanning at event entry
- [ ] Payment gateway integration (Stripe, PayPal)
- [ ] Event analytics and reporting
- [ ] Refund management system
- [ ] Multi-language support
- [ ] Mobile app development
- [ ] Real-time event status updates
- [ ] Advanced search and filtering
- [ ] User ratings and reviews

## Contributing

When making changes:
1. Follow existing code style and conventions
2. Test all changes thoroughly
3. Update this README if adding new features
4. Use descriptive commit messages
5. Ensure all servlets have proper authentication checks

## Development Team

The **DIZAZ Group** - UiTM Project Team
- Mohamad Nur Ikhmal - Project Manager
- Tengku Ahmad Danial - Head Developer & Designer
- Muhammad 'Athif Dzikri - UI/UX Designer
- Amier Zhafran - Database Designer

## License

This project is developed for educational purposes in collaboration with UiTM and Grab Malaysia.

## Support

For issues and questions:
- **Hotline**: +60 16-262 4834 / +60 11-6551 3006
- **Email**: support@grab.uitm.edu.my
- **Website**: https://www.grab.com.my

## Version History

### v1.0 (Current)
- Initial stable release
- Complete user management system
- Event creation and ticketing
- Admin dashboard with statistics
- Delete functionality for all management sections

---

**Last Updated**: January 20, 2026
**Status**: Production Ready
