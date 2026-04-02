# SkillPath - Placement Preparation App

SkillPath is a mobile application that helps students prepare for placements from their first year. It provides a structured roadmap covering coding, communication, aptitude, and trending technologies.

## Features

### 🎯 Core Features
- **Structured Learning Paths**: Four main tracks - Java, C++, Aptitude, and Communication
- **YouTube Video Integration**: Curated top-rated YouTube videos with descriptions for each topic
- **Quiz System**: Topic-wise quizzes with 50% passing requirement to unlock next topics
- **Progress Tracking**: Real-time progress tracking with persistent storage
- **Dashboard**: Comprehensive dashboard showing overall progress, completed topics, and average scores
- **Leaderboard**: Competitive leaderboard to motivate students
- **Multi-language Support**: Language selection feature for learning in preferred language

### 📱 Screens
1. **Splash Screen**: Welcome screen with app branding
2. **Login/Register**: User authentication screens
3. **Home Screen**: Main navigation with learning tracks
4. **Topic List Screen**: Shows all topics in a track with unlock status
5. **Topic Detail Screen**: Displays recommended YouTube videos with descriptions
6. **Quiz Screen**: Interactive quiz with timer and score tracking
7. **Dashboard Screen**: Personal progress overview
8. **Leaderboard Screen**: Rankings and top performers
9. **Language Selection**: Choose preferred language for learning

## Tech Stack

- **Frontend**: Flutter & Dart
- **State Management**: Provider (available, using SharedPreferences for now)
- **Local Storage**: SharedPreferences for progress persistence
- **Video Integration**: URL Launcher for YouTube videos
- **Backend Ready**: Architecture prepared for Spring Boot integration

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── video_model.dart      # Video data model
│   └── user_progress.dart    # Progress tracking model
├── services/
│   ├── progress_service.dart # Progress persistence service
│   ├── video_service.dart    # Video data service (ready for YouTube API)
│   └── language_service.dart # Language selection service
├── screens/
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── register_screen.dart
│   ├── home_screen.dart
│   ├── topic_list_screen.dart
│   ├── topic_detail_screen.dart
│   ├── quiz_screen.dart
│   ├── dashboard_screen.dart
│   ├── leaderboard_screen.dart
│   └── language_selection_screen.dart
└── utils/
    └── progress_data.dart    # Course topics and structure
```

## Key Features Implementation

### 1. Progress Tracking
- Uses SharedPreferences for persistent storage
- Tracks quiz scores, completed topics, and unlock status
- Calculates overall progress across all courses

### 2. Quiz System
- 5 questions per quiz with 15-second timer per question
- Requires 50%+ score to unlock next topic
- Immediate feedback with score display
- Comprehensive questions for all tracks

### 3. Video Integration
- Video model with title, description, channel info, views, and ratings
- Ready for YouTube Data API integration
- Currently uses mock data with placeholder videos
- Video descriptions for quick understanding

### 4. Language Support
- Support for 8 languages: English, Hindi, Telugu, Tamil, Kannada, Marathi, Gujarati, Bengali
- Language preference saved in SharedPreferences
- Ready for localization implementation

## Getting Started

1. **Install Dependencies**
   ```bash
   flutter pub get
   ```

2. **Run the App**
   ```bash
   flutter run
   ```

## Future Enhancements

- [ ] Integrate YouTube Data API for real video fetching
- [ ] Connect to Spring Boot backend for user management
- [ ] Implement Firebase/MySQL database integration
- [ ] Add more quiz questions and topics
- [ ] Implement full localization with translated content
- [ ] Add video player within app (using youtube_player_flutter)
- [ ] Add user profiles and social features
- [ ] Implement push notifications for reminders

## Dependencies

- `flutter`: SDK
- `shared_preferences`: Local storage
- `url_launcher`: Open YouTube videos
- `intl`: Internationalization support
- `provider`: State management (ready for use)
- `animations`: UI animations
- `flutter_vector_icons`: Icon library

## Notes

- The app currently uses mock data for videos. Replace `VideoService.fetchVideosFromAPI()` with actual YouTube Data API calls.
- Progress is stored locally. For multi-device sync, integrate with backend.
- Quiz questions are embedded in code. Consider moving to a database for easier updates.
- Language selection UI is implemented. Add actual translations for full localization.

## License

© 2024 SkillPath - All rights reserved
