# SkillPath Backend - Spring Boot

This is the Spring Boot backend for SkillPath mobile application.

## Features

- User Authentication (Register/Login with OTP)
- JWT Token-based Authentication
- User Progress Tracking
- Leaderboard Management
- RESTful API Endpoints

## Tech Stack

- Spring Boot 3.x
- Spring Security
- Spring Data JPA
- MySQL Database
- JWT Authentication
- OTP Service (Email/SMS)

## Setup Instructions

1. Install Java 17 or higher
2. Install MySQL and create database `skillpath_db`
3. Update `application.properties` with your database credentials
4. Run the application: `mvn spring-boot:run`

## API Endpoints

### Authentication
- POST `/api/auth/register` - Register new user
- POST `/api/auth/login` - Login with password
- POST `/api/auth/send-otp` - Send OTP to email/phone
- POST `/api/auth/verify-otp` - Verify OTP
- POST `/api/auth/resend-otp` - Resend OTP

### Progress
- POST `/api/progress/save` - Save user progress
- GET `/api/progress` - Get user progress

### Leaderboard
- GET `/api/leaderboard` - Get leaderboard

## Database Schema

See `src/main/resources/schema.sql` for database schema.





