# 🎯 SIMPLE FIX - Start Backend in 3 Steps

## ❌ Error: "Backend server is not running"

## ✅ FIX IT NOW - 3 STEPS:

### STEP 1: Start MySQL ⚡
```bash
# Open Command Prompt (as Administrator)
net start MySQL80
```
**Wait for:** "The MySQL80 service was started successfully."

---

### STEP 2: Start Backend in VS Code 🚀

**Method A - Easiest:**
1. In VS Code, press `Ctrl+P`
2. Type: `SkillPathApplication.java`
3. Press Enter
4. Click the **green "Run" button** above `main` method
5. **DONE!** ✅

**Method B - Using Terminal:**
1. In VS Code, press `` Ctrl+` `` (backtick) to open terminal
2. Type:
   ```bash
   cd backend
   mvn spring-boot:run
   ```
3. Wait for: `Started SkillPathApplication`

---

### STEP 3: Try Registering Again ✅
- Go to your Flutter app
- Click "Register"
- **Should work now!** 🎉

---

## 🌐 Will It Work in Chrome?

**YES!** ✅ It works in Chrome, but you MUST start the backend first!

**For Chrome/Web:**
- Backend URL: `http://localhost:8080/api` ✅
- Already configured correctly
- Just start backend and it works!

---

## 📦 Do You Need Extensions?

**YES, you need these VS Code extensions:**

1. **Extension Pack for Java** (Microsoft)
   - Press `Ctrl+Shift+X`
   - Search: "Extension Pack for Java"
   - Click Install

2. **Spring Boot Extension Pack** (VMware)
   - Search: "Spring Boot Extension Pack"
   - Click Install

**Or run this:**
```bash
# Double-click this file:
install_extensions.bat
```

---

## 🔍 How to Know It's Working:

**Backend is running when you see:**
```
Started SkillPathApplication in 2.345 seconds
```

**Then when you register:**
- Check the VS Code terminal (where backend is running)
- You'll see: `OTP for your@email.com: 123456`
- Use that OTP in the app!

---

## ⚠️ Common Issues:

### "Java not found"
- Install Java JDK 17: https://adoptium.net/
- Restart VS Code

### "Maven not found"
- Install Extension Pack for Java (includes Maven)
- Or install Maven separately

### "MySQL won't start"
- Run Command Prompt as Administrator
- Or start from Services: `services.msc` → Find MySQL80 → Start

### "Port 8080 in use"
- Close other applications using port 8080
- Or change port in `application.properties`

---

## ✅ Quick Test:

1. ✅ MySQL running? → `net start MySQL80`
2. ✅ Backend running? → See "Started SkillPathApplication"
3. ✅ Try register → Should work!

**That's it! Simple!** 🚀

