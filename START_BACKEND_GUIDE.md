# 🚀 How to Start Backend Server - Step by Step

## ❌ Error You're Seeing:
"Backend server is not running. Please start the Spring Boot server on port 8080."

## ✅ Solution: Start the Spring Boot Backend

### Option 1: Start Backend in VS Code (EASIEST) ⭐

1. **Open VS Code**
2. **Open the backend file:**
   - Navigate to: `backend/src/main/java/com/skillpath/SkillPathApplication.java`
   - Or press `Ctrl+P` and type: `SkillPathApplication.java`

3. **Click the "Run" button:**
   - You'll see a green "Run" button above the `main` method
   - Click it!
   - Or press `F5` to debug

4. **Wait for startup:**
   - Look at the "Terminal" or "Debug Console" at the bottom
   - You should see: `Started SkillPathApplication in X.XXX seconds`
   - ✅ Backend is now running!

### Option 2: Start Backend Using Terminal

1. **Open Terminal in VS Code:**
   - Press `` Ctrl+` `` (backtick) or go to Terminal → New Terminal

2. **Navigate to backend folder:**
   ```bash
   cd backend
   ```

3. **Start Spring Boot:**
   ```bash
   mvn spring-boot:run
   ```

4. **Wait for:**
   ```
   Started SkillPathApplication in X.XXX seconds
   ```

### Option 3: Start Backend Using Command Prompt

1. **Open Command Prompt** (as Administrator if needed)

2. **Navigate to project:**
   ```bash
   cd D:\flutter\project\learning\backend
   ```

3. **Start Spring Boot:**
   ```bash
   mvn spring-boot:run
   ```

## 🔍 How to Know Backend is Running:

✅ **Success indicators:**
- Terminal shows: `Started SkillPathApplication`
- No error messages
- Port 8080 is listening
- You can see Spring Boot logo in terminal

❌ **If you see errors:**
- Check MySQL is running: `net start MySQL80`
- Check Java is installed: `java -version`
- Check Maven is installed: `mvn -version`

## 🌐 Will It Work in Chrome?

**YES!** It will work in Chrome (web) once backend is running.

**For Chrome/Web:**
- Backend URL: `http://localhost:8080/api` ✅
- Flutter web uses `localhost` directly
- Make sure backend is running first!

**For Android Emulator:**
- Backend URL: `http://10.0.2.2:8080/api` ✅
- Already configured in code

**For Physical Device:**
- Backend URL: `http://YOUR_COMPUTER_IP:8080/api`
- Need to update in `api_service.dart`

## 📋 Quick Checklist:

Before registering a user:
- [ ] MySQL is running (`net start MySQL80`)
- [ ] Spring Boot backend is running (see above)
- [ ] Terminal shows "Started SkillPathApplication"
- [ ] No errors in backend console

## 🎯 Step-by-Step for First Time:

### 1. Start MySQL:
```bash
# Open Command Prompt as Administrator
net start MySQL80
```

### 2. Start Backend in VS Code:
- Open: `backend/src/main/java/com/skillpath/SkillPathApplication.java`
- Click "Run" button
- Wait for "Started SkillPathApplication"

### 3. Run Flutter App:
- Open: `lib/main.dart`
- Press `F5`
- Select Chrome as device
- Try to register

### 4. Check OTP:
- After clicking "Register"
- Check VS Code terminal (where backend is running)
- You'll see: `OTP for email@example.com: 123456`
- Use that OTP in the app

## 🆘 Troubleshooting:

### Error: "Java not found"
**Solution:** Install Java JDK 17
- Download: https://adoptium.net/
- Install and restart VS Code

### Error: "Maven not found"
**Solution:** Install Maven or use VS Code Java extension
- VS Code Java extension includes Maven
- Or install: https://maven.apache.org/download.cgi

### Error: "MySQL connection failed"
**Solution:** 
1. Start MySQL: `net start MySQL80`
2. Check password in `application.properties` is `aditya`

### Error: "Port 8080 already in use"
**Solution:**
1. Find what's using port 8080
2. Stop that application
3. Or change port in `application.properties`:
   ```properties
   server.port=8081
   ```

## ✅ Success!

Once backend is running, you'll see:
- ✅ No more "Backend server is not running" error
- ✅ Registration works
- ✅ OTP appears in backend console
- ✅ User saved to database

**The key is: Backend MUST be running before using the app!**

