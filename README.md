#  AnandResort — Resort Management & Booking Web Application

**AnandResort** is a complete **Resort Management and Online Booking Web Application** developed using **Java Spring MVC**, **Apache Tomcat**, **MySQL**, and modern web technologies.

The application provides a complete digital platform for managing resort services, rooms, halls, dining, mandap, gallery, bookings, and other resort-related operations.

The system is divided into two major sections:

* (A)- **General Zone** — Designed for customers/visitors
* (B)- **Admin Zone** — Designed for resort administrators and management

The application is fully connected with a **MySQL database** and provides dynamic data management through the backend.

---

##  Project Overview

AnandResort is designed to provide an attractive and user-friendly resort website along with a powerful administration panel.

Customers can explore the resort, view available rooms and facilities, check dining and event services, browse the gallery, and make bookings.

Administrators can manage resort information, rooms, halls, dining services, mandap, gallery images, bookings, and other important resort operations through the Admin Zone.

---

#  Key Features

##  General Zone

The General Zone is designed for customers and website visitors.

###  Home

* Attractive resort homepage
* Resort introduction
* Featured services
* Rooms and facilities
* Dining information
* Gallery
* Contact information
* Booking options

### Rooms

Customers can:

* View available rooms
* View room details
* Check room facilities
* View room images
* Check room pricing
* Make room bookings

###  Halls

The application provides information about different halls available at the resort.

Features include:

* Hall details
* Hall capacity
* Hall facilities
* Hall images
* Hall pricing
* Hall booking

###  Dining

Customers can explore resort dining facilities.

Features include:

* Dining information
* Food services
* Dining facilities
* Restaurant information
* Menu/service details

###  Mandap

The Mandap module is designed for weddings and other traditional events.

Features include:

* Mandap details
* Capacity information
* Facilities
* Images
* Event booking

###  Gallery

Visitors can explore the resort through a dynamic image gallery.

Gallery includes:

* Resort images
* Rooms
* Halls
* Dining
* Mandap
* Events
* Other facilities

###  Booking

Customers can submit booking requests for resort services.

The booking system can manage:

* Customer details
* Booking details
* Service selection
* Date
* Number of guests
* Contact information
* Booking status

###  Contact

Visitors can contact the resort through the contact section.

---

#  Admin Zone

The Admin Zone provides complete management functionality for the resort administrator.

Administrators can manage different modules and resort information from a centralized dashboard.

##  Admin Dashboard

The dashboard provides an overview of the resort management system.

It can include:

* Total bookings
* Total rooms
* Total halls
* Total dining services
* Total mandap
* Gallery management
* Customer information
* Booking information

---

##  Room Management

Admin can:

* Add rooms
* Update rooms
* Delete rooms
* View rooms
* Manage room details
* Manage room price
* Manage room facilities
* Manage room images

---

##  Hall Management

Admin can:

* Add halls
* Update halls
* Delete halls
* View hall details
* Manage hall capacity
* Manage pricing
* Manage facilities

---

##  Dining Management

Admin can manage resort dining services.

Operations include:

* Add dining services
* Update dining information
* Delete dining services
* View dining details
* Manage food/service information

---

##  Mandap Management

Admin can manage wedding and event mandap services.

Operations include:

* Add mandap
* Update mandap
* Delete mandap
* View mandap details
* Manage capacity
* Manage pricing
* Manage facilities

---

##  Gallery Management

Admin can manage the resort gallery.

Operations include:

* Add images
* Update gallery information
* Delete images
* View gallery
* Organize resort images

---

##  Booking Management

Admin can manage customer bookings.

Features include:

* View bookings
* View customer details
* Manage booking requests
* Update booking status
* Delete bookings
* Manage service bookings

---

#  Main Modules

The application contains multiple modules required for complete resort management.

| Module      | Description                         |
| ----------- | ----------------------------------- |
| 1. Home     | Resort homepage and introduction    |
| 2. Rooms   | Room information and management     |
| 3. Halls    | Hall and event space management     |
| 4. Dining  | Dining and food services            |
| 5. Mandap   | Wedding and event mandap management |
| 6. Gallery | Resort image gallery                |
| 7. Booking  | Customer booking management         |
| 8. Customer | Customer information                |
| 9. Admin    | Administration and management       |
| 10. Contact  | Customer communication              |
| 11. About    | Resort information                  |

---

#  Application Architecture

AnandResort follows the **MVC (Model-View-Controller)** architecture using Spring MVC.

```text
                    ┌─────────────────────┐
                    │       CLIENT        │
                    │  Browser / Customer  │
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │       VIEW          │
                    │ HTML / CSS / JSP    │
                    │ Bootstrap / JS      │
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │    CONTROLLER       │
                    │     Spring MVC      │
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │       MODEL         │
                    │ Java Classes / DTO  │
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │   DATABASE LAYER    │
                    │      MySQL          │
                    └─────────────────────┘
```

---

#  Technology Stack

## Backend

*  Java
*  Spring MVC
*  Apache Tomcat
*  JDBC / Database Connectivity
*  MVC Architecture

## Frontend

*  HTML5
*  CSS3
*  Bootstrap
*  JavaScript

    Responsive Web Design

## Database

* MySQL
* XAMPP
* MySQL Database Server

## Development Environment

* Eclipse IDE
* Apache Tomcat Server
* XAMPP
* MySQL
* Git & GitHub

---

#  Database

AnandResort uses **MySQL** as the relational database.

The database stores information related to:

* Customers
* Rooms
* Halls
* Dining
* Mandap
* Gallery
* Bookings
* Resort services
* Admin-related data

The Java Spring MVC application communicates with the MySQL database to perform CRUD operations.

### CRUD Operations

The application supports:

```text
CREATE
READ
UPDATE
DELETE
```

These operations are used throughout the Admin Zone for managing resort data.

---

#  Project Structure

The project follows a standard Java web application structure.

```text
AnandResort/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── Controller/
│       │   ├── DAO/
│       │   ├── Model/
│       │   └── Service/
│       │
│       ├── resources/
│       │
│       └── webapp/
│           ├── WEB-INF/
│           │   ├── views/
│           │   └── web.xml
│           │
│           ├── css/
│           ├── js/
│           ├── images/
│           └── ...
│
├── WebContent/
│
├── pom.xml
│
└── README.md
```

> The exact folder structure may vary depending on the Eclipse Dynamic Web Project configuration.

---

# ⚙️ Installation & Setup

Follow these steps to run AnandResort locally.

## 1. Install Required Software

Install:

* Java JDK
* Eclipse IDE
* Apache Tomcat
* XAMPP
* MySQL
* Web Browser

---

## 2. Clone the Repository

```bash
git clone https://github.com/amityadav14042004-design/anandresort
```

Navigate to the project:

```bash
cd AnandResort
```

---

## 3. Start XAMPP

Open XAMPP Control Panel.

Start:

```text
Apache
MySQL
```

---

## 4. Create Database

Open:

```text
http://localhost/phpmyadmin
```

Create the required AnandResort database.

Example:

```sql
CREATE DATABASE anandresort;
```

Import the project's SQL database file if provided.

---

## 5. Configure Database Connection

Update the database configuration according to your local MySQL setup.

Example:

```text
Database: anandresort
Username: root
Password: 
Host: localhost
Port: 3306
```

> Change the username, password, database name, or port if your local configuration is different.

---

## 6. Configure Apache Tomcat

In Eclipse:

```text
Window
   ↓
Preferences
   ↓
Server
   ↓
Runtime Environments
   ↓
Add
   ↓
Apache Tomcat
```

Select your installed Tomcat version and configure its installation directory.

---

## 7. Import Project into Eclipse

Open Eclipse:

```text
File
 ↓
Import
 ↓
Existing Projects into Workspace
```

Select the AnandResort project.

---

## 8. Run the Application

Right-click the project:

```text
Run As
   ↓
Run on Server
```

Select:

```text
Apache Tomcat
```

Then start the server.

The application will open in your browser.

Example:

```text
http://localhost:8080/AnandResort/
```

---

# 🔑 Admin Zone

The Admin Zone provides authorized access to resort management functionality.

Administrators can manage:

```text
Rooms
Halls
Dining
Mandap
Gallery
Bookings
Customers
Services
```

> Configure your actual admin login credentials according to your application's database/configuration.

---


---

#  Future Enhancements

The following features can be added in future versions:

* Online payment integration
* Email confirmation
* SMS notifications
* Advanced booking calendar
* Room availability tracking
* Customer authentication
* Role-based access control
* Online food ordering
* Review and rating system
* Google Maps integration
* REST API
* Mobile application
* Cloud deployment

---

#  Project Objectives

The main objectives of AnandResort are:

* To provide an online platform for resort visitors.
* To simplify resort service management.
* To provide an efficient booking system.
* To manage rooms, halls, dining, mandap and other services.
* To provide centralized administration.
* To reduce manual management work.
* To store resort and customer data securely in a database.
* To provide a responsive and user-friendly interface.

---

#  Developer

**AnandResort — Resort Management & Booking Web Application**

Developed as a complete Java Web Application using:

```text
Java
Spring MVC
Apache Tomcat
MySQL
HTML
CSS
Bootstrap
JavaScript
Eclipse
XAMPP
```

---

#  License:-

This project is developed for educational and project demonstration purposes.

© 2026 AnandResort. All Rights Reserved.
