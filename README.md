🛍️ Fashion Store Management System
📖 Overview

The Fashion Store Management System is a web-based application built with Laravel, Bootstrap, and MySQL.
It helps fashion store owners manage products, customers, orders, and inventory efficiently.
The system features a responsive user interface, role-based authentication, and a clean MVC architecture for maintainability and scalability.

⚙️ Tech Stack

Framework: Laravel 10 (PHP)

Frontend: HTML, CSS, JavaScript, Bootstrap 5

Database: MySQL

Tools: Composer, Artisan CLI, phpMyAdmin, Git


🧩 MVC Architecture

This project follows the Model-View-Controller (MVC) design pattern provided by Laravel.

Model:
Represents the data layer. Models such as Product, Customer, and Order interact directly with the MySQL database using Eloquent ORM.
Each model defines its relationships (e.g., Product hasMany OrderDetail).

View:
Handles the presentation layer using Blade templates and Bootstrap for responsive design.
Views include pages such as product lists, order management, dashboards, and authentication pages.

Controller:
Manages the application logic and routes between Model and View.
Controllers like ProductController, OrderController, and CustomerController process user input, retrieve data, and render appropriate views.

🚀 Features
👕 Product Management

Add, edit, delete, and categorize products.

Manage product details: size, color, price, and stock quantity.

🧍 Customer Management

Track customer profiles and order history.

Search, filter, and update customer information.

🛒 Order Management

Create and manage orders with multiple products.

Update order status and generate invoices.

View total revenue and daily reports.

📦 Inventory Management

Auto-update stock quantity after each order.

Low-stock notifications.

👤 Authentication & Authorization

Secure login and registration with Laravel Auth.

Role-based access (Admin, Staff).
