# 🏥 AI Drug Stock-Out Forecaster

A PHP-based stock management system with AI-powered predictions for healthcare facilities. Helps prevent drug stock-outs through intelligent forecasting, automated alerts, and streamlined reorder management.

![PHP Version](https://img.shields.io/badge/PHP-8.3.30-blue)
![MySQL](https://img.shields.io/badge/MySQL-5.7+-orange)
![Bootstrap](https://img.shields.io/badge/Bootstrap-5-purple)
![License](https://img.shields.io/badge/License-MIT-green)

**Live Demo:** [https://storeforecastersystem.altechspheresolns.com/](https://storeforecastersystem.altechspheresolns.com/)

---

## 📋 Table of Contents

- [Features](#features)
- [System Requirements](#system-requirements)
- [Installation on XAMPP](#installation-on-xampp)
- [Configuration](#configuration)
- [Database Setup](#database-setup)
- [Test Data Setup](#test-data-setup)
- [Running the Application](#running-the-application)
- [Default Login Credentials](#default-login-credentials)
- [User Roles](#user-roles)
- [Folder Structure](#folder-structure)
- [Prediction Algorithm](#prediction-algorithm)
- [API Endpoints](#api-endpoints)
- [Security Features](#security-features)
- [Troubleshooting](#troubleshooting)
- [Tech Stack](#tech-stack)
- [Future Enhancements](#future-enhancements)
- [License](#license)

---

## ✨ Features

- **User Authentication** - Secure login with email verification and bcrypt password hashing
- **Role-Based Access Control** - Separate dashboards for Admin and Staff users
- **Health Center Management** - Manage multiple healthcare facilities from one platform
- **Drug Inventory Tracking** - Complete drug catalog with batch numbers, expiry dates, and QR codes
- **AI Stock-Out Predictions** - Smart algorithm using 30-day consumption patterns
- **Automated Alerts** - Real-time low stock and stock-out risk notifications
- **Reorder Request System** - Staff can request, Admin can approve/reject with notes
- **Patient Records Management** - Track patient visits, diagnoses, and prescribed drugs
- **Supplier Management** - Maintain supplier catalog for procurement
- **Comprehensive Reporting** - Consumption trends, stock movements, and analytics
- **System Customization** - Adjust sidebar color, font family, and font size

---

## 💻 System Requirements

### Software Requirements
| Software | Minimum Version | Recommended |
|----------|----------------|-------------|
| **XAMPP / WAMP / MAMP** | Any version with PHP 7.4+ | XAMPP 8.2+ |
| **PHP** | 7.4 | 8.3.30 |
| **MySQL / MariaDB** | 5.7 | MariaDB 10.4+ |
| **Web Browser** | Modern (Chrome, Firefox, Edge) | Latest version |

### PHP Extensions Required
- `mysqli` - Database connection
- `session` - User session management
- `json` - API responses
- `filter` - Input sanitization
- `mail` - Email verification (optional)

### Apache Modules Required
- `mod_rewrite` - URL routing
- `mod_headers` - Security headers

---

## 🚀 Installation on XAMPP

### Step 1: Install XAMPP

If you don't have XAMPP installed:
1. Download XAMPP from [https://www.apachefriends.org/](https://www.apachefriends.org/)
2. Run the installer with default settings
3. Launch XAMPP Control Panel

### Step 2: Start Required Services

Open XAMPP Control Panel and start:
- **Apache** (Click "Start")
- **MySQL** (Click "Start")

![XAMPP Control Panel](https://i.imgur.com/placeholder.png)

### Step 3: Clone or Download the Project

**Option A: Clone with Git (if you have Git installed)**
```bash
cd C:\xampp\htdocs
git clone https://github.com/yourusername/ai-drug-stock-forecaster.git
Option B: Download ZIP

Download the project ZIP file

Extract to C:\xampp\htdocs\stock_forecaster

Step 4: Verify Installation
Your folder structure should look like:

text
C:\xampp\htdocs\
└── stock_forecaster/
    ├── index.php
    ├── login.php
    ├── dashboard.php
    ├── config/
    ├── database/
    ├── includes/
    ├── api/
    └── assets/
⚙️ Configuration
Step 1: Configure Database Connection
Edit config/database.php:

php
<?php
// Database configuration for XAMPP
$db_host = 'localhost';
$db_user = 'root';        // Default XAMPP username
$db_pass = '';            // Default XAMPP password (empty)
$db_name = 'stock_forecaster';

// Create connection
$conn = mysqli_connect($db_host, $db_user, $db_pass, $db_name);

// Check connection
if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}
?>
Step 2: Configure Apache (if needed)
Ensure mod_rewrite is enabled:

Open C:\xampp\apache\conf\httpd.conf

Find and uncomment (remove #):

apache
LoadModule rewrite_module modules/mod_rewrite.so
Change AllowOverride None to AllowOverride All in the <Directory> section

Restart Apache from XAMPP Control Panel

Step 3: PHP Configuration (Optional)
For better performance, edit C:\xampp\php\php.ini:

ini
max_execution_time = 120
memory_limit = 256M
upload_max_filesize = 10M
post_max_size = 10M
🗄️ Database Setup
Method 1: Using phpMyAdmin (Recommended)
Open your browser and go to: http://localhost/phpmyadmin

Click New on the left sidebar

Enter database name: stock_forecaster

Choose utf8_general_ci as collation

Click Create

Click on the new database (stock_forecaster)

Click the Import tab

Click Choose File and select database/schema.sql

Click Go at the bottom

Method 2: Using MySQL Command Line
bash
# Open MySQL in XAMPP shell
cd C:\xampp\mysql\bin
mysql -u root

# Create and import database
CREATE DATABASE stock_forecaster;
USE stock_forecaster;
SOURCE C:/xampp/htdocs/stock_forecaster/database/schema.sql;
EXIT;
Database Tables Created
After successful import, you will see these tables:

users - User accounts (admin/staff)

email_verifications - Email verification codes

health_centers - Healthcare facilities

drugs - Drug catalog

stock - Current stock levels

drug_usage - Drug consumption records

patient_records - Patient visits

predictions - AI stock-out predictions

reorders - Reorder requests

suppliers - Supplier information

system_settings - System customization

🧪 Test Data Setup
After database is created, set up test data:

Open your browser

Navigate to: http://localhost/stock_forecaster/test_setup.php

Click "Setup Test Data" button

Wait for confirmation message

This will create:

2 health centers (Kampala HC, Jinja Regional Hospital)

5 sample drugs (with reorder levels)

Stock records for each health center

1 admin user and 1 staff user

Sample patient records

Initial predictions

▶️ Running the Application
Step 1: Access the Application
Open your browser and go to:

text
http://localhost/stock_forecaster/
You will be redirected to the login page automatically.

Step 2: Login
Use the default credentials (after running test_setup.php):

Role	Email	Password
Admin	admin@test.com	admin123
Staff	staff@test.com	staff123
Step 3: Explore the System
Admin Dashboard Features:
Dashboard - View system statistics

Health Centers - Add/edit health facilities

Drugs - Manage drug catalog

Suppliers - Manage pharmaceutical suppliers

Stock - View all stock levels

Predictions - Generate and view AI predictions

Alerts - View low stock alerts

Patient Records - View all patient visits

Reorder Requests - Approve/reject reorders

Reports - Generate reports

Settings - Customize system appearance

Staff Dashboard Features:
Dashboard - View health center stats

Stock - Update stock levels (own center only)

Predictions - View stock-out predictions

Alerts - View low stock alerts

Patient Records - Record patient visits

Reorder Requests - Submit new reorder requests

👥 User Roles
Administrator (Admin)
Full system access

Manage health centers, drugs, suppliers

Approve/reject reorder requests

View all reports and analytics

Add staff users

Customize system settings

Staff User
Limited to assigned health center

Update stock levels

Record patient visits

View predictions and alerts

Submit reorder requests

View own center's reports

📁 Folder Structure
text
stock_forecaster/
│
├── index.php                    # Redirects to login
├── login.php                    # User login page
├── logout.php                   # Session destruction
├── register_admin.php           # Admin registration
├── dashboard.php                # Main dashboard
├── health_centers.php           # Health center management
├── drugs.php                    # Drug management
├── suppliers.php                # Supplier management
├── stock.php                    # Stock management
├── predictions.php              # AI predictions
├── alerts.php                   # Stock alerts
├── patient_records.php          # Patient records
├── reorders.php                 # Reorder management
├── reports.php                  # Reports
├── settings.php                 # System settings
├── test_setup.php               # Test data generator
├── .htaccess                    # Apache configuration
│
├── api/                         # API endpoints
│   ├── login.php
│   ├── register_admin.php
│   ├── fetch_dashboard_stats.php
│   ├── add_drug.php
│   ├── update_stock.php
│   ├── fetch_predictions.php
│   ├── fetch_alerts.php
│   ├── submit_reorder.php
│   ├── approve_reorder.php
│   ├── record_patient.php
│   └── fetch_reports.php
│
├── assets/                      # Frontend assets
│   ├── css/
│   │   └── custom.css
│   └── js/
│       ├── main.js
│       └── qr-scanner.js
│
├── includes/                    # Reusable components
│   ├── auth.php                 # Authentication check
│   ├── admin_auth.php           # Admin-only check
│   ├── header.php               # Page header
│   ├── footer.php               # Page footer
│   └── sidebar.php              # Navigation sidebar
│
├── config/                      # Configuration
│   └── database.php             # Database connection
│
└── database/                    # Database schema
    └── schema.sql               # Complete database schema
🧠 Prediction Algorithm
The AI prediction engine uses a simple but effective algorithm:

Calculation Formula
text
Average Daily Usage = Total Consumption (Last 30 days) / 30
Days Remaining = Current Stock / Average Daily Usage
Risk Level Classification
Days Remaining	Risk Level	Action Required
< 5 days	🔴 HIGH	Reorder immediately
5-10 days	🟡 MEDIUM	Plan reorder soon
> 10 days	🟢 LOW	Monitor regularly
Seasonal Adjustments
Rainy Season (March-May, Oct-Nov): 1.4x factor (increased malaria)

Dry Season (June-September): 1.0x factor (normal)

Harmattan (December-February): 1.2x factor (respiratory issues)

Example Calculation
text
Drug: Artemether/Lumefantrine
Current Stock: 450 tablets
Last 30 days usage: 300 tablets
Average daily usage: 300 ÷ 30 = 10 tablets/day
Days remaining: 450 ÷ 10 = 45 days
Risk Level: LOW (Green)
🔌 API Endpoints
Endpoint	Method	Description	Auth Required
/api/login.php	POST	User authentication	No
/api/register_admin.php	POST	Admin registration	No
/api/fetch_dashboard_stats.php	GET	Dashboard metrics	Yes
/api/add_drug.php	POST	Add new drug	Admin only
/api/update_stock.php	POST	Update stock levels	Yes
/api/fetch_predictions.php	GET	Get AI predictions	Yes
/api/fetch_alerts.php	GET	Get stock alerts	Yes
/api/submit_reorder.php	POST	Submit reorder request	Staff/Admin
/api/approve_reorder.php	POST	Approve/reject reorder	Admin only
/api/record_patient.php	POST	Record patient visit	Yes
API Response Format
Success Response:

json
{
    "success": true,
    "message": "Operation completed successfully",
    "data": {}
}
Error Response:

json
{
    "success": false,
    "message": "Error description"
}
🔒 Security Features
Feature	Implementation
Password Storage	bcrypt hashing
SQL Injection	Prepared statements (100%)
XSS Protection	htmlspecialchars() on output
Session Security	PHP secure sessions
Email Verification	Token-based verification
HTTPS	Enforced via .htaccess
Directory Protection	.htaccess blocking
Role-Based Access	Granular permissions
🐛 Troubleshooting
Common Issues and Solutions
1. Database Connection Error
text
Error: Connection failed: Access denied for user 'root'@'localhost'
Solution: Check config/database.php credentials:

php
$db_user = 'root';
$db_pass = '';  // Empty for XAMPP default
2. 404 Not Found
Solution:

Ensure project is in C:\xampp\htdocs\stock_forecaster

Access via http://localhost/stock_forecaster/

3. Blank White Page
Solution: Enable PHP error reporting in config/database.php:

php
error_reporting(E_ALL);
ini_set('display_errors', 1);
4. Email Verification Not Working
Solution: For local development, you can:

Use MailHog for testing

Or modify registration to auto-verify:

sql
UPDATE users SET email_verified = 1 WHERE id = 1;
5. mod_rewrite Not Working
Solution:

Open C:\xampp\apache\conf\httpd.conf

Uncomment: LoadModule rewrite_module modules/mod_rewrite.so

Restart Apache

6. Port 80 Already in Use
Solution:

Stop Skype (uses port 80)

Or change Apache port in XAMPP → Config → httpd.conf (change Listen 80 to Listen 8080)

Access via http://localhost:8080/stock_forecaster/

🛠️ Tech Stack
Frontend
HTML5

CSS3

Bootstrap 5

JavaScript (ES6)

jQuery 3.6.0

Backend
PHP 8.3.30

MySQLi (Prepared Statements)

Session Management

Database
MariaDB 11.4.10 / MySQL 5.7+

Server
Apache (XAMPP)

mod_rewrite

mod_headers

🔮 Future Enhancements
Mobile Application (Android/iOS)

WhatsApp/SMS Alerts

Barcode Scanning Integration

Advanced Machine Learning Predictions

Automated Purchase Orders (PDF)

Multi-language Support (Luganda, Swahili)

Excel/PDF Report Export

Real-time Dashboard (WebSockets)

Two-Factor Authentication

Audit Logging

📝 License
This project is licensed under the MIT License - see the LICENSE file for details.

👨‍💻 Author
AI Drug Stock-Out Forecaster Team

Project Repository: https://github.com/yourusername/ai-drug-stock-forecaster

Live Demo: https://storeforecastersystem.altechspheresolns.com/

🙏 Acknowledgments
Bootstrap Team for the amazing CSS framework

jQuery contributors

PHP community

All healthcare workers who inspired this project

📞 Support
For issues, questions, or contributions:

Check the Troubleshooting section

Open an issue on GitHub

Contact the development team

