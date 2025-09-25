# eShop - Web Programming 1 Tutorial Project

## Overview

This is a comprehensive **eCommerce Web Application** developed as a tutorial project for the **Web Programming 1 module** at the **Java Institute for Advanced Technology (JIAT)**. The project demonstrates fundamental web development concepts including server-side programming with PHP, database integration with MySQL, and responsive frontend design using HTML, CSS, Bootstrap, and JavaScript.

## Project Description

eShop is a fully functional online shopping platform that allows users to browse products, manage shopping carts, maintain wishlists, and complete purchases. The application includes separate interfaces for customers and administrators, providing a complete eCommerce experience.

## Features

### User Features
- **User Registration & Authentication**: Secure signup/signin system with session management
- **Product Browsing**: Browse products with category filtering and search functionality
- **Advanced Search**: Search products by multiple criteria
- **Product Details**: Detailed product view with images, descriptions, and specifications
- **Shopping Cart**: Add, remove, and modify items in the cart with quantity management
- **Wishlist**: Save favorite products for future purchases
- **User Profile**: Update personal information and profile pictures
- **Purchase History**: View past orders and transaction details
- **Invoice Generation**: Generate and print purchase invoices
- **Product Reviews**: Leave feedback and ratings for purchased items
- **Messaging System**: Communicate with sellers and administrators

### Seller Features
- **Product Management**: Add, update, and delete products
- **Inventory Management**: Track product quantities and availability
- **Sales History**: View selling statistics and transaction history
- **Product Status Control**: Enable/disable product listings

### Administrator Features
- **Admin Dashboard**: Comprehensive overview of platform statistics
- **User Management**: View, block/unblock user accounts
- **Product Management**: Monitor and control all product listings
- **Category Management**: Add and manage product categories
- **Sales Analytics**: Track monthly and total sales data
- **Invoice Management**: Oversee all platform transactions
- **Messaging System**: Communicate with users and resolve issues

## Technical Stack

### Frontend
- **HTML5**: Semantic markup structure
- **CSS3**: Custom styling with responsive design
- **Bootstrap 5**: CSS framework for responsive UI components
- **Bootstrap Icons**: Icon library for enhanced UI
- **JavaScript (Vanilla)**: Client-side functionality and AJAX requests

### Backend
- **PHP**: Server-side programming language
- **MySQL**: Relational database management
- **Session Management**: User authentication and state management

### Additional Libraries
- **PHPMailer**: Email functionality for notifications
- **Custom CSS**: Brand-specific styling and layouts

## Installation & Setup

### Prerequisites
- **Web Server**: Apache/Nginx with PHP support
- **PHP**: Version 7.4 or higher
- **MySQL**: Version 5.7 or higher
- **Web Browser**: Modern browser with JavaScript enabled

### Installation Steps

1. **Clone or Download the Project**
   ```bash
   git clone <repository-url>
   cd eshop-wp1-tutorial
   ```

2. **Database Setup**
   - Import the database schema from `database/eshop_new.mwb` using MySQL Workbench
   - Or create the database manually with required tables

3. **Configure Database Connection**
   - Open `connection.php`
   - Update database credentials:
   ```php
   Database::$connection = new mysqli("your_host", "your_username", "your_password", "your_database", "3306");
   ```

4. **Web Server Configuration**
   - Place project files in web server document root
   - Ensure PHP has write permissions for image upload directories
   - Configure virtual host if needed

5. **Email Configuration (Optional)**
   - Configure SMTP settings in PHPMailer files for email functionality

6. **Access the Application**
   - Navigate to `http://localhost/eshop-wp1-tutorial/` in your browser
   - Create user accounts or admin accounts to test functionality

## Learning Objectives

This project helps students learn:

### PHP Programming Concepts
- **Object-Oriented Programming**: Database class implementation
- **Session Management**: User authentication and state persistence
- **File Handling**: Image uploads and processing
- **Form Processing**: GET/POST request handling
- **Database Integration**: CRUD operations with MySQL
- **Security**: Input validation and SQL injection prevention

### Frontend Development
- **Responsive Design**: Mobile-first approach with Bootstrap
- **JavaScript DOM Manipulation**: Dynamic content updates
- **AJAX Programming**: Asynchronous server communication
- **CSS Styling**: Custom designs and animations
- **User Experience**: Intuitive navigation and feedback

### Database Design
- **Relational Database**: Table relationships and normalization
- **Primary/Foreign Keys**: Data integrity constraints
- **SQL Queries**: Complex joins and data retrieval
- **Data Modeling**: eCommerce domain modeling

### Web Development Best Practices
- **MVC Pattern**: Separation of concerns
- **Code Organization**: Modular file structure
- **Error Handling**: User-friendly error messages
- **Security**: Authentication and authorization
- **Performance**: Optimized queries and caching
