# Quick Start Guide - SkillPath

## ✅ All Errors Fixed!

### Issues Resolved:
1. ✅ **Platform._operatingSystem error** - Fixed by removing Platform dependency and using kIsWeb check
2. ✅ **Network connection errors** - Added proper error handling and platform-specific URLs
3. ✅ **Backend service layer** - Complete implementation with database saving
4. ✅ **Email service** - Configured to work with or without email setup (prints OTP to console in dev)

## 🚀 How to Run the App

### Step 1: Start the Backend (Spring Boot)

1. **Install MySQL** (if not installed)
   - Download from: https://dev.mysql.com/downloads/
   - Create a database: `skillpath_db`

2. **Configure Database**
   - Open `backend/src/main/resources/application.properties`
   - Update these lines:
     ```properties
     spring.datasource.username=root
     spring.datasource.password=YOUR_MYSQL_PASSWORD
     ```

3. **Start Backend**
   ```bash
   cd backend
   mvn spring-boot:run
   ```
   - Backend will run on: `http://localhost:8080`
   - Check console for OTP codes (they're printed there in development)

### Step 2: Configure Flutter App

1. **Update API URL** (if needed)
   - Open `lib/services/api_service.dart`
   - The URL is already set correctly:
     - Web: `http://localhost:8080/api`
     - Android Emulator: `http://10.0.2.2:8080/api`
     - Physical Device: Change to your computer's IP (e.g., `http://192.168.1.100:8080/api`)

2. **Run Flutter App**
   ```bash
   flutter pub get
   flutter run
   ```

## 📝 Important Notes

### For Android Emulator:
- Use: `http://10.0.2.2:8080/api` (already configured)
- This is the special IP that maps to `localhost` on your computer

### For Physical Device:
1. Find your computer's IP address:
   - Windows: `ipconfig` (look for IPv4 Address)
   - Mac/Linux: `ifconfig` or `ip addr`
2. Update `baseUrl` in `api_service.dart` to: `http://YOUR_IP:8080/api`
3. Make sure phone and computer are on the same WiFi network

### For iOS Simulator:
- Use: `http://localhost:8080/api` (already configured)

### OTP in Development:
- OTP codes are printed to the Spring Boot console
- Look for output like:
  ```
  ========================================
  OTP for user@example.com: 123456
  ========================================
  ```

## 🔧 Troubleshooting

### Error: "Backend server is not running"
- **Solution**: Start the Spring Boot backend first
- Check if it's running on port 8080

### Error: "Connection refused"
- **Solution**: 
  - Make sure backend is running
  - Check if port 8080 is not blocked by firewall
  - For physical device, ensure correct IP address

### Error: "Failed to fetch"
- **Solution**: 
  - Check network connection
  - Verify backend URL is correct
  - Make sure backend CORS is configured

### Database Connection Error:
- **Solution**:
  - Make sure MySQL is running
  - Check database credentials in `application.properties`
  - Database will be created automatically if `createDatabaseIfNotExist=true`

## 📱 Testing Registration Flow

1. **Start Backend** - Run Spring Boot server
2. **Open App** - Launch Flutter app
3. **Register** - Fill in registration form
4. **Check Console** - OTP will be printed in Spring Boot console
5. **Enter OTP** - Use the OTP from console
6. **Success!** - User will be saved to database

## 🎯 What's Working Now

✅ User registration with database saving  
✅ OTP generation and verification  
✅ User login with password  
✅ OTP-based login  
✅ JWT token generation  
✅ Password encryption (BCrypt)  
✅ Database persistence  
✅ Error handling  
✅ Platform-specific URL handling  

## 📞 Next Steps

1. **Configure Email** (Optional):
   - Add email credentials to `application.properties`
   - OTP will be sent via email instead of console

2. **Deploy Backend**:
   - Deploy to cloud (AWS, Heroku, etc.)
   - Update Flutter app with production URL

3. **Add More Features**:
   - Progress tracking API
   - Leaderboard API
   - User profile management

