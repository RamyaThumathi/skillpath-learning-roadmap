# 🚀 Quick Setup - SkillPath Project

## ✅ MySQL Already Configured!

Your MySQL credentials are set:
- **Username:** `root`
- **Password:** `aditya`
- **Database:** `skillpath_db` (auto-created)

## 📦 Quick Installation (3 Steps)

### 1. Install Required Software

**Java JDK 17:**
- Download: https://adoptium.net/temurin/releases/
- Select: Windows x64, JDK 17
- Install and verify: `java -version`

**MySQL (if not installed):**
- Download: https://dev.mysql.com/downloads/installer/
- Install with root password: `aditya`

### 2. Install VS Code Extensions

**Option A: Use Batch File (Easiest)**
```bash
# Double-click or run:
install_extensions.bat
```

**Option B: Manual Installation**
1. Open VS Code
2. Press `Ctrl+Shift+X`
3. Install these extensions:
   - Extension Pack for Java (Microsoft)
   - Spring Boot Extension Pack (VMware)
   - Flutter (Dart Code)

### 3. Start Services & Run

**Start MySQL:**
```bash
# Run as Administrator:
start_mysql.bat

# Or manually:
net start MySQL80
```

**Run Spring Boot:**
1. Open VS Code
2. Open: `backend/src/main/java/com/skillpath/SkillPathApplication.java`
3. Click "Run" button or press `F5`

**Run Flutter:**
1. Open: `lib/main.dart`
2. Press `F5` or click "Run"

## 🧪 Quick Test

1. **Start MySQL:** `net start MySQL80`
2. **Start Spring Boot:** Run `SkillPathApplication.java` in VS Code
3. **Start Flutter:** Run `main.dart` in VS Code
4. **Register User:** Fill form → Check Spring Boot console for OTP
5. **Verify Database:** 
   ```sql
   mysql -u root -p
   USE skillpath_db;
   SELECT * FROM users;
   ```

## 📚 Detailed Guides

- **`SETUP_INSTRUCTIONS.md`** - Complete step-by-step setup
- **`VS_CODE_SETUP_GUIDE.md`** - VS Code specific configuration
- **`QUICK_START_GUIDE.md`** - Quick start after setup

## ⚙️ Configuration Files

All configuration is done:
- ✅ MySQL password: `aditya` (in `application.properties`)
- ✅ Database auto-creation enabled
- ✅ VS Code settings configured
- ✅ Launch configurations ready

## 🎯 What's Ready

- ✅ Backend Spring Boot project
- ✅ Flutter mobile app
- ✅ Database configuration
- ✅ VS Code workspace settings
- ✅ Extension installation scripts

## 🆘 Need Help?

1. Check `SETUP_INSTRUCTIONS.md` for detailed steps
2. Verify MySQL is running: `net start MySQL80`
3. Check Java version: `java -version` (must be 17+)
4. Reload VS Code after installing extensions

---

**You're all set! Just install the software, extensions, and run!** 🎉

