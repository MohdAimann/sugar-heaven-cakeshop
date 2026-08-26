# Sugar Heaven — CakeShop System

E-commerce website for a cake shop ("Sugar Heaven") with a customer storefront and a full admin panel for managing cakes, categories, orders, and employees.

## Features

**Storefront**
- Product catalog with category / sub-category browsing and search
- Shopping cart (session-based) & wishlist
- Checkout with billing/shipping address + payment method
- Order history, order details, pending orders, order tracking
- Customer registration, login, forgot-password, my-account

**Admin Panel**
- Dashboard
- Manage cakes (add/edit/delete, multiple images per product)
- Manage brands & sub-categories
- Manage orderings (approve/update orders)
- Registered users listing
- Employee management (add/edit employees)
- Update contact info

## Tech Stack

| Layer | Technology |
|---|---|
| Backend | PHP (mysqli + PDO) |
| Database | MySQL (`sugarheaven2.sql`) |
| Frontend | Bootstrap 3, jQuery, Owl Carousel, Slick, Font Awesome |
| Server | XAMPP / Apache |

## Architecture

```
CakeShop System/
├── index.php                  # Storefront home + add-to-cart handler
├── category.php               # Category browsing
├── product-details.php        # Product page
├── my-cart.php / my-wishlist.php
├── bill-ship-addresses.php    # Checkout
├── payment-method.php / order-details.php / track-order.php
├── includes/config.php        # DB connection (frontend)
├── assets/  assets2/          # Images & CSS/JS libraries
├── img/, css/, js/, font/
└── admin/
    ├── dashboard.php          # Admin dashboard
    ├── manage-cake.php / add-cake.php / edit-cake.php
    ├── manage-brands.php / manage-sub-category.php
    ├── manage-Orderings.php   # Order management
    ├── reg-users.php          # Registered customers
    ├── employee.php           # Employee management
    ├── productimages/<id>/    # Uploaded product photos per product ID
    └── includes/config.php    # DB connection (admin)
```

## Installation

1. Install [XAMPP](https://www.apachefriends.org/) (Apache + MySQL).
2. Copy the project folder into `C:\xampp\htdocs\`.
3. Start **Apache** and **MySQL**.
4. Open phpMyAdmin → create database `sugarheaven` → import `sugarheaven2.sql`.
5. DB credentials default to `root` with empty password in `includes/config.php` and `admin/includes/config.php` — edit if yours differ.

## Usage

- Storefront: `http://localhost/CakeShop%20System/`
- Admin panel: `http://localhost/CakeShop%20System/admin/`

## API Documentation

No public REST API — all interactions are server-rendered PHP pages. Key internal entry points:

| Endpoint | Purpose |
|---|---|
| `index.php?action=add&id={productId}` | Add item to session cart |
| `check_availability.php` | Email availability check (AJAX) |
| `admin/get_subcat.php` | Fetch sub-categories by brand (AJAX) |

## Screenshots

*(tambah screenshot storefront & admin dashboard di sini)*
