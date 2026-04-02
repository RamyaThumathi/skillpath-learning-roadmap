# Complete Setup Instructions - SkillPath

## ✅ MySQL Configuration (Already Done!)

Your MySQL credentials are configured:
- **Username:** `root`
- **Password:** `aditya`
- **Database:** `skillpath_db` (will be created automatically)

## 📦 Step-by-Step Installation

### Step 1: Install Java JDK 17

1. **Download:**
   - Go to: https://adoptium.net/temurin/releases/
   - Select: Windows x64, JDK 17
   - Download and install

2. **Verify:**
   ```bash
   java -version
   ```
   Should show: `openjdk version "17.x.x"`

3. **Set JAVA_HOME (if needed):**
   - Windows: Search "Environment Variables"
   - Add new: `JAVA_HOME` = `C:\Program Files\Eclipse Adoptium\jdk-17.x.x-hotspot`
   - Add to PATH: `%JAVA_HOME%\bin`

### Step 2: Install MySQL (If Not Installed)

1. **Download:**
   - Go to: https://dev.mysql.com/downloads/installer/
   - Download: MySQL Installer for Windows

2. **Install:**
   - Choose: "Developer Default"
   - Set root password: `aditya`
   - Port: `3306` (default)
   - Complete installation

3. **Start MySQL:**
   ```bash
   # Open Command Prompt as Administrator
   net start MySQL80
   ```

4. **Verify:**
   ```bash
   mysql -u root -p
   # Enter password: aditya
   ```

### Step 3: Install VS Code Extensions

**Open VS Code and install these extensions:**

1. **Extension Pack for Java** (by Microsoft)
   - Press `Ctrl+Shift+X`
   - Search: "Extension Pack for Java"
   - Click Install

2. **Spring Boot Extension Pack** (by VMware)
   - Search: "Spring Boot Extension Pack"
   - Click Install

3. **Flutter** (by Dart Code)
   - Search: "Flutter"
   - Click Install

**Or install via command line:**
```bash
code --install-extension vscjava.vscode-java-pack
code --install-extension vmware.vscode-spring-boot
code --install-extension Dart-Code.flutter
```

### Step 4: Configure VS Code for Java

1. **Open Command Palette:** `Ctrl+Shift+P`
2. Type: `Java: Configure Java Runtime`
3. Select your JDK 17 installation path
4. VS Code will detect it automatically

### Step 5: Open Project

```bash
# Navigate to project
cd D:\flutter\project\learning

# Open in VS Code
code .
```

### Step 6: Start MySQL Service

**Option A: Command Line (Run as Administrator)**
```bash
net start MySQL80
```

**Option B: Services Window**
- Press `Win+R`
- Type: `services.msc`
- Find "MySQL80"
- Right-click → Start

### Step 7: Run Spring Boot Backend

**In VS Code:**
1. Open: `backend/src/main/java/com/skillpath/SkillPathApplication.java`
2. Click the "Run" button above `main` method
3. Or press `F5`

**Or Terminal:**
```bash
cd backend
mvn spring-boot:run
```

**Wait for:**
```
Started SkillPathApplication in X.XXX seconds
```

### Step 8: Run Flutter App

**In VS Code:**
1. Open any Dart file (e.g., `lib/main.dart`)
2. Press `F5` or click "Run" button
3. Select device (emulator/phone)

**Or Terminal:**
```bash
flutter run
```

## 🧪 Test the Setup

### Test 1: MySQL Connection
```bash
mysql -u root -p
# Password: aditya
# Should connect successfully
```

### Test 2: Spring Boot
- Backend should start on `http://localhost:8080`
- Check console for: "Started SkillPathApplication"
- Database `skillpath_db` created automatically

### Test 3: Flutter App
1. Open app
2. Go to Register screen
3. Fill form:
   - Name: Test User
   - Email: test@example.com
   - Phone: 1234567890
   - Password: test123
4. Click Register
5. Check Spring Boot console for OTP
6. Enter OTP to complete registration

### Test 4: Database
```sql
USE skillpath_db;
SHOW TABLES;
SELECT * FROM users;
-- Should show your registered user
```

## 🔧 Troubleshooting

### Issue: Java Not Found
**Solution:**
```bash
# Check if Java is installed
java -version

# If not found, install JDK 17
# Then set JAVA_HOME environment variable
```

### Issue: MySQL Won't Start
**Solution:**
```bash
# Check if service exists
sc query MySQL80

# Start service
net start MySQL80

# If error, check MySQL installation
```

### Issue: Spring Boot Won't Start
**Solution:**
1. Check Java version: `java -version` (must be 17+)
2. Clean Maven cache:
   ```bash
   cd backend
   mvn clean install
   ```
3. Check MySQL is running
4. Verify credentials in `application.properties`

### Issue: Port 8080 Already in Use
**Solution:**
1. Find process using port:
   ```bash
   netstat -ano | findstr :8080
   ```
2. Kill process or change port in `application.properties`:
   ```properties
   server.port=8081
   ```

### Issue: VS Code Java Extension Not Working
**Solution:**
1. Reload VS Code: `Ctrl+Shift+P` → "Reload Window"
2. Check Java path: `Ctrl+Shift+P` → "Java: Configure Java Runtime"
3. Install JDK 17 if not installed

## 📋 Quick Reference

### Start Services:
```bash
# MySQL
net start MySQL80

# Spring Boot (in backend folder)
mvn spring-boot:run

# Flutter
flutter run
```

### Stop Services:
```bash
# MySQL
net stop MySQL80

# Spring Boot
Press Ctrl+C in terminal
```

### Check Status:
```bash
# Java
java -version

# MySQL
mysql --version

# Maven
mvn -version

# Flutter
flutter --version
```

## ✅ Verification Checklist

- [ ] Java JDK 17 installed and verified
- [ ] MySQL installed and running
- [ ] MySQL root password set to `aditya`
- [ ] VS Code extensions installed
- [ ] Spring Boot starts successfully
- [ ] Database `skillpath_db` created
- [ ] Flutter app runs
- [ ] Can register new user
- [ ] OTP appears in Spring Boot console
- [ ] User saved to database

## 🎉 You're All Set!

Once all checkboxes are done, your SkillPath application is ready to use!

For detailed information, see:
- `VS_CODE_SETUP_GUIDE.md` - VS Code specific setup
- `QUICK_START_GUIDE.md` - Quick start instructions
- `IMPLEMENTATION_SUMMARY.md` - Feature documentation

