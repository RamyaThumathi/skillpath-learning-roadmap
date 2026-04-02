# VS Code Setup Guide - SkillPath Project

## 📋 Prerequisites Installation

### 1. Install Java JDK 17 or Higher

**Download:**
- Visit: https://adoptium.net/ (or Oracle JDK)
- Download JDK 17 or 18 for your OS
- Install it

**Verify Installation:**
```bash
java -version
javac -version
```

**Set JAVA_HOME (if needed):**
- Windows: Add environment variable `JAVA_HOME` pointing to JDK installation folder
- Example: `C:\Program Files\Java\jdk-17`

### 2. Install MySQL

**Download MySQL:**
- Visit: https://dev.mysql.com/downloads/installer/
- Download MySQL Installer for Windows
- Install MySQL Server

**During Installation:**
- Set root password: `aditya` (as per your requirement)
- Remember the port (default: 3306)

**Verify Installation:**
```bash
mysql --version
```

**Start MySQL Service:**
- Windows: Open Services → Find "MySQL80" → Start it
- Or use: `net start MySQL80` (as Administrator)

### 3. Install Maven (Optional - VS Code Extension can use embedded)

**Download:**
- Visit: https://maven.apache.org/download.cgi
- Extract and add to PATH

**Verify:**
```bash
mvn -version
```

## 🔌 VS Code Extensions Installation

### Required Extensions:

1. **Extension Pack for Java**
   - Open VS Code
   - Press `Ctrl+Shift+X` (Extensions)
   - Search: "Extension Pack for Java"
   - Install by Microsoft
   - Includes:
     - Language Support for Java
     - Debugger for Java
     - Test Runner for Java
     - Maven for Java
     - Project Manager for Java

2. **Spring Boot Extension Pack**
   - Search: "Spring Boot Extension Pack"
   - Install by VMware
   - Includes Spring Boot tools

3. **Flutter Extension**
   - Search: "Flutter"
   - Install by Dart Code
   - Includes Dart language support

4. **MySQL Extension (Optional)**
   - Search: "MySQL"
   - Install by Jun Han

### Install All at Once:
```bash
code --install-extension vscjava.vscode-java-pack
code --install-extension vmware.vscode-spring-boot
code --install-extension Dart-Code.flutter
code --install-extension cweijan.vscode-mysql-client2
```

## ⚙️ Project Configuration

### 1. Open Project in VS Code

```bash
cd D:\flutter\project\learning
code .
```

### 2. Configure Java in VS Code

1. Press `Ctrl+Shift+P`
2. Type: "Java: Configure Java Runtime"
3. Select your JDK 17 installation path

### 3. Configure MySQL Connection

**Using MySQL Extension:**
1. Click MySQL icon in sidebar
2. Click "+" to add connection
3. Enter:
   - Host: `localhost`
   - Port: `3306`
   - User: `root`
   - Password: `aditya`
   - Database: `skillpath_db` (will be created automatically)

**Or Create Database Manually:**
```sql
CREATE DATABASE skillpath_db;
```

## 🚀 Running the Application

### Step 1: Start MySQL

**Windows:**
```bash
# Open Command Prompt as Administrator
net start MySQL80
```

**Or use Services:**
- Press `Win+R` → Type `services.msc`
- Find "MySQL80" → Right-click → Start

### Step 2: Run Spring Boot Backend

**Option A: Using VS Code**
1. Open `backend` folder in VS Code
2. Open `backend/src/main/java/com/skillpath/SkillPathApplication.java`
3. Click "Run" button above `main` method
4. Or press `F5` to debug

**Option B: Using Terminal**
```bash
cd backend
mvn spring-boot:run
```

**Option C: Using Maven Wrapper (if available)**
```bash
cd backend
./mvnw spring-boot:run
```

**Expected Output:**
```
Started SkillPathApplication in X.XXX seconds
```

### Step 3: Run Flutter App

**In VS Code:**
1. Open Flutter project root
2. Press `F5` or click "Run" button
3. Select device (emulator/phone)

**Or Terminal:**
```bash
flutter run
```

## ✅ Verification Checklist

### Backend Running:
- [ ] MySQL service is running
- [ ] Spring Boot starts without errors
- [ ] Console shows: "Started SkillPathApplication"
- [ ] Database `skillpath_db` is created automatically
- [ ] Tables `users` and `otps` are created

### Flutter App:
- [ ] App launches successfully
- [ ] Can navigate to Register screen
- [ ] Can fill registration form
- [ ] Backend connection works (no network errors)

## 🔍 Troubleshooting

### Java Not Found:
```bash
# Check JAVA_HOME
echo %JAVA_HOME%

# If empty, set it:
setx JAVA_HOME "C:\Program Files\Java\jdk-17"
```

### MySQL Connection Error:
1. Check MySQL service is running
2. Verify credentials in `application.properties`
3. Test connection:
   ```bash
   mysql -u root -p
   # Enter password: aditya
   ```

### Spring Boot Won't Start:
1. Check Java version: `java -version` (should be 17+)
2. Clean and rebuild:
   ```bash
   cd backend
   mvn clean install
   mvn spring-boot:run
   ```

### Port 8080 Already in Use:
- Change port in `application.properties`:
  ```properties
  server.port=8081
  ```
- Update Flutter app URL accordingly

### Maven Dependencies Error:
```bash
cd backend
mvn clean install -U
```

## 📝 Quick Commands Reference

```bash
# Start MySQL
net start MySQL80

# Stop MySQL
net stop MySQL80

# Check MySQL Status
mysql -u root -p -e "SELECT 1"

# Run Spring Boot
cd backend
mvn spring-boot:run

# Run Flutter
flutter run

# Check Java
java -version

# Check Maven
mvn -version
```

## 🎯 Next Steps After Setup

1. **Test Registration:**
   - Open Flutter app
   - Go to Register screen
   - Fill form and submit
   - Check Spring Boot console for OTP
   - Enter OTP to complete registration

2. **Verify Database:**
   - Open MySQL client
   - Check `skillpath_db` database
   - Verify `users` table has your registered user

3. **Test Login:**
   - Use registered credentials
   - Try both password and OTP login

## 📞 Need Help?

- Check `QUICK_START_GUIDE.md` for detailed instructions
- Check `IMPLEMENTATION_SUMMARY.md` for feature documentation
- Verify all extensions are installed in VS Code
- Make sure MySQL service is running

