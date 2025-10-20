# airbnb-clone-project-RAO-
AirBnB Clone Project
** Overview**
The AirBnB Clone project aims to recreate core features of the popular AirBnB platform, including property listings, booking management, user authentication, and payment processing. The goal is to build a scalable, full-stack web application following best practices in software design and teamwork.
Team Roles
1. Backend Developer
Responsible for designing and implementing the server-side logic of the application. This includes creating RESTful APIs, managing authentication, handling business logic, and integrating with the database.

2. Frontend Developer
Builds the user interface using modern frontend technologies. They ensure the platform is visually appealing, responsive, and provides a smooth user experience when interacting with backend APIs.

3. Database Administrator (DBA)
Manages database design, structure, and optimization. Responsible for maintaining data integrity, setting up backups, and ensuring efficient query performance.

4. DevOps Engineer
Sets up and maintains CI/CD pipelines, automates deployments, and manages cloud infrastructure. Ensures the project runs smoothly in different environments (development, staging, and production).

5. UI/UX Designer
Designs user-friendly interfaces and ensures consistency across pages. Responsible for wireframes, prototypes, and usability testing to enhance the overall user experience.

6. Project Manager
Coordinates the team, manages timelines, and ensures all project requirements are met. Acts as a liaison between developers, designers, and stakeholders.

 Technology Stack
Technology	Purpose
Django	A powerful Python-based web framework used for building the backend and RESTful APIs.
PostgreSQL	A robust relational database used to store users, properties, bookings, and reviews.
GraphQL	Enables flexible data querying between frontend and backend services.
React.js	A JavaScript library for building dynamic and interactive frontend interfaces.
Docker	Containerizes the application to ensure consistency across environments.
GitHub Actions	Automates testing, building, and deployment processes through CI/CD.
 Database Design
Key Entities and Fields
1. Users

id: Unique identifier

name: Full name

email: User’s email address

password_hash: Encrypted password

role: Defines user type (guest or host)

2. Properties

id: Property ID

owner_id: Linked to user (host)

title: Name of property

description: Detailed information

price_per_night: Cost of stay per night

3. Bookings

id: Booking ID

user_id: Linked to user (guest)

property_id: Linked to property

check_in_date / check_out_date: Booking duration

status: Booking status (confirmed, cancelled, etc.)

4. Reviews

id: Review ID

user_id: Reviewer’s ID

property_id: Reviewed property

rating: Numerical score

comment: User feedback

5. Payments

id: Payment ID

booking_id: Linked to booking

amount: Total paid

method: Payment type (M-Pesa, card, stripe, paypal.)

status: Payment status

Relationships

A user can own multiple properties.

A property can have many bookings and reviews.

A booking belongs to one user and one property.

A payment belongs to one booking.

Feature Breakdown
1. User Management
Handles user registration, login, profile management, and authentication. Enables both hosts and guests to access the platform securely.

2. Property Management
Allows hosts to create, update, and delete listings. Includes features for uploading photos, setting prices, and managing availability.

3. Booking System

Enables users to search, book, and manage reservations. It ensures accurate date availability and prevents double-booking.

4. Review System

Allows guests to rate and review properties after stays. Helps build trust and provides valuable feedback to hosts.

5. Payment Integration

Securely processes payments through services like Stripe or M-Pesa. Tracks transaction history for both hosts and guests.

6. Admin Dashboard

Provides admins with tools to monitor users, properties, and payments to ensure compliance and system health.

API Security
Key Security Measures

Authentication: Ensures only verified users access protected routes (e.g., JWT tokens or OAuth2).

Authorization: Controls access levels between roles (admin, host, guest).

Data Encryption: Protects sensitive data such as passwords and payment information.

Rate Limiting: Prevents abuse by limiting excessive API calls.

Input Validation: Prevents SQL injection and cross-site scripting attacks.

Importance

User Data Protection: Safeguards private user information.
Payment Security: Prevents financial fraud.
System Integrity: Protects APIs from unauthorized manipulation and DDoS attacks.

 CI/CD Pipeline

Continuous Integration/Continuous Deployment (CI/CD) automates the process of testing, building, and deploying code. This ensures faster delivery and reduces human error.

Importance

Detects bugs early through automated testing.

Speeds up feature releases.

Ensures consistent deployment environments.

Tools

GitHub Actions – Automates build and test pipelines.

Docker – Ensures code runs the same across environments.

AWS / Render / Vercel – Used for staging and production deployments.

