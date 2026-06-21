# Hospital Management System - Complete Setup Guide

## Quick Start (Recommended: XAMPP)

### Prerequisites
- **XAMPP** (PHP + Apache + MySQL in one package)
- Download from: https://www.apachefriends.org/download.html

### Installation Steps

#### Step 1: Install XAMPP
1. Download XAMPP Windows installer
2. Run the installer (default path: `C:\xampp`)
3. During installation, you can uncheck unwanted services (keep Apache & MySQL)

#### Step 2: Copy Project Files
1. Open `C:\xampp\htdocs`
2. Copy the `hospital` folder from your project into `htdocs`
   - Result: `C:\xampp\htdocs\hospital\`

#### Step 3: Start Services
1. Open **XAMPP Control Panel**
2. Click **Start** for:
   - Apache (Web Server)
   - MySQL (Database Server)

Status should show:
```
Apache: Running (Process ID xxxx)
MySQL: Running (Process ID xxxx)
```

#### Step 4: Create Database & Import SQL
1. Open browser and go to: **http://localhost/phpmyadmin**
2. Login (default: username=root, no password)
3. Create new database:
   - Database name: `hms`
   - Click **Create**
4. Select the `hms` database
5. Click **Import** tab
6. Upload SQL file: `hospital\hospital\SQL File\hms.sql`
7. Click **Import**

#### Step 5: Configure Database Connection
The config is already set for XAMPP defaults:
- Server: `localhost`
- User: `root`
- Password: (empty)
- Database: `hms`

File location: `hospital\hospital\hms\include\config.php`

#### Step 6: Run the Application
Open browser and visit:
- **Frontend (Public)**: http://localhost/hospital/
- **Admin Panel**: http://localhost/hospital/hms/admin/
- **Doctor Panel**: http://localhost/hospital/hms/doctor/
- **Patient Panel**: http://localhost/hospital/hms/

### Login Credentials

| Role | Email/Username | Password |
|------|---|---|
| **Admin** | admin | Test@12345 |
| **Patient** | johndoe12@test.com | Test@123 |
| **Doctor** | anujk123@test.com | Test@123 |

---

## Alternative Setup Methods

### Option 2: Laragon (Lightweight, Portable)
- Download: https://laragon.org/
- Lighter than XAMPP, includes Node.js, Composer
- Follow same database import steps

### Option 3: Wamp Server
- Download: https://wampserver.com/
- Similar to XAMPP setup

### Option 4: Manual PHP + MySQL (Advanced)
- Install PHP 8.2 or higher
- Install MySQL 8.0 or higher
- Update `config.php` with your credentials
- Run: `php -S localhost:8000`

---

## Project Structure

```
hospital/
├── assets/              # CSS, JS, Images, Fonts
│   ├── css/
│   ├── js/
│   ├── images/
│   └── fonts/
├── hms/                 # Application logic
│   ├── admin/           # Admin panel
│   ├── doctor/          # Doctor dashboard
│   ├── include/         # Config & includes
│   └── [php files]      # Core application
└── SQL File/            # Database SQL dump
    └── hms.sql

```

## Features Overview

### For Patients
- Register & Login
- Book Appointments
- View Appointment History
- Manage Medical History
- Update Profile

### For Doctors
- View Appointments
- Manage Patient Records
- Update Availability
- View Patient History

### For Admins
- Manage Doctors & Specializations
- Manage Patients
- View Appointments
- Generate Reports
- Manage User Accounts

---

## Troubleshooting

### "Connection refused" error
- [ ] MySQL is not running - start it in XAMPP
- [ ] Wrong database credentials - check `config.php`
- [ ] Database `hms` doesn't exist - create and import SQL

### "Page not found"
- [ ] Check URL: `http://localhost/hospital/`
- [ ] Apache not running - start it in XAMPP
- [ ] Project not in correct folder

### "Access Denied" errors
- [ ] Clear browser cookies/cache
- [ ] Check database user permissions
- [ ] Verify credentials in `config.php`

### Database import fails
- [ ] Ensure database `hms` is created first
- [ ] Check SQL file is not corrupted
- [ ] Verify MySQL is running

---

## Important Security Notes

⚠️ **This is a development/testing system. For production:**
- Change default passwords immediately
- Use strong, unique admin credentials
- Enable HTTPS
- Implement proper authentication
- Add input validation
- Enable CSRF protection
- Regular security audits

---

## Support

If you encounter issues:
1. Check the error message carefully
2. Verify all services are running
3. Check database connection
4. Review config file settings
5. Check browser console for errors (F12)

