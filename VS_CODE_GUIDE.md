# Hospital Management System - VS Code Quick Start

## 🚀 Quick Setup (3 Steps)

### Step 1: Install Recommended Extensions
VS Code will prompt you to install recommended extensions. Click **Install All** or:
1. Press `Ctrl+Shift+X` (Extensions)
2. Search for: **PHP Intellisense**, **Intelephense**, **PHP-CS-Fixer**
3. Click Install

### Step 2: Open the Integrated Terminal
Press `` Ctrl+` `` to open VS Code's integrated terminal

### Step 3: Run the Project
Press `Ctrl+Shift+B` or go to **Terminal > Run Task** and select:

```
🚀 Start PHP Development Server
```

This will start PHP on **http://localhost:8000**

---

## 📋 Available VS Code Tasks

Press `Ctrl+Shift+B` to see all tasks:

| Task | What it does |
|------|---|
| 🚀 **Start PHP Development Server** | Runs PHP server on localhost:8000 |
| 📁 **Open in Browser (Frontend)** | Opens frontend at http://localhost:8000/ |
| 👤 **Open Admin Panel** | Opens admin at http://localhost:8000/hms/admin/ |
| 🏥 **Open Doctor Panel** | Opens doctor at http://localhost:8000/hms/doctor/ |
| 🔧 **Setup XAMPP + Database** | Automated XAMPP setup with database import |
| 🔗 **MySQL Connection Test** | Tests MySQL connectivity |

---

## 🔑 Login Credentials

After starting the server, use these to login:

```
Admin Panel (http://localhost:8000/hms/admin/)
  Username: admin
  Password: Test@12345

Patient Panel (http://localhost:8000/)
  Email: johndoe12@test.com
  Password: Test@123

Doctor Panel (http://localhost:8000/hms/doctor/)
  Email: anujk123@test.com
  Password: Test@123
```

---

## 📂 Project Structure in VS Code

```
Hospital Management/
├── .vscode/              ← VS Code config (tasks, debug, settings)
├── hospital/
│   └── hospital/         ← Main application
│       ├── hms/          ← Core application
│       │   ├── admin/    ← Admin panel
│       │   ├── doctor/   ← Doctor panel
│       │   └── include/  ← Config & helpers
│       ├── assets/       ← CSS, JS, Images
│       └── SQL File/     ← Database schema
├── SETUP_GUIDE.md        ← Detailed setup guide
└── setup.ps1             ← Automated setup script
```

---

## 🛠️ VS Code Tips

### Debug PHP Code
1. Add breakpoints (click line number)
2. Go to **Run > Start Debugging** (F5)
3. Select **PHP: Listen for XDebug**
4. Refresh your browser to hit breakpoints

### See PHP Errors
Errors appear in the VS Code **Debug Console** (Ctrl+Shift+Y)

### Format Code
1. Right-click any PHP file
2. Select **Format Document** (or press Shift+Alt+F)

### Find & Replace
- `Ctrl+F` - Find
- `Ctrl+H` - Find & Replace
- `Ctrl+Shift+F` - Find in entire project

### Git Integration
- `Ctrl+Shift+G` - Open Git panel
- See file changes, commit, push directly in VS Code

---

## 🚨 First Time Setup

If this is your first time:

### Option A: Quick (Use PHP Built-in Server) - ✅ RECOMMENDED
1. Press `Ctrl+` ` to open terminal
2. Press `Ctrl+Shift+B` → Select **🚀 Start PHP Development Server**
3. Wait 3 seconds for "Listening on http://localhost:8000"
4. Open http://localhost:8000/ in browser

### Option B: Full Setup (XAMPP + MySQL)
1. Press `Ctrl+Shift+B`
2. Select **🔧 Setup XAMPP + Database**
3. Follow the prompts
4. Start Apache & MySQL in XAMPP Control Panel
5. Press `Ctrl+Shift+B` → Start PHP Development Server

---

## ⚠️ Troubleshooting

### "Address already in use" error
Port 8000 is already in use:
```powershell
# Kill the process using port 8000
netstat -ano | findstr :8000
taskkill /PID <PID> /F
```

Then restart the server.

### PHP not found
Install PHP:
- Download: https://www.php.net/downloads
- Or use XAMPP: https://www.apachefriends.org/

### Database connection error
1. Press `Ctrl+Shift+B` → **🔗 MySQL Connection Test**
2. If failed, setup XAMPP first: `Ctrl+Shift+B` → **🔧 Setup XAMPP + Database**

### Server crashes on startup
Check the terminal for error messages. Common issues:
- Port 8000 already in use
- PHP not installed
- Missing extensions

---

## 🎯 Next Steps

1. **Explore the Code**: Open files in Explorer (Ctrl+E)
2. **Check Database**: 
   - Open `hospital/hospital/SQL File/hms.sql` to see schema
   - View `hospital/hospital/hms/include/config.php` for DB config
3. **Modify Files**: Edit any `.php`, `.html`, `.css`, `.js` file
4. **Test Changes**: Refresh browser to see changes immediately

---

## 📖 Documentation

- **Setup Guide**: See `SETUP_GUIDE.md`
- **Project Readme**: See `hospital/hospital/Readme.txt`
- **PHP Docs**: https://www.php.net/manual/

---

## 🆘 Need Help?

1. Check **Terminal** panel for error messages (Ctrl+`)
2. Check **Debug Console** (Ctrl+Shift+Y) for PHP errors
3. See `SETUP_GUIDE.md` for troubleshooting section

