# Quizle - AI Quiz Generator

A Flutter app that lets students generate and take quizzes using the Gemini API. Type any topic and create AI-powered quizzes with local progress tracking.

## Features!

### 🏠 Home Screen
- Quick access to recent quizzes
- Start a new quiz by typing any topic
- Suggested topics for inspiration
- Clean, modern interface with sky blue theme

### 📝 Quiz Screen
- Interactive quiz interface with progress tracking
- Multiple choice questions with instant feedback
- Explanations for correct answers
- Score tracking and completion summary

### 📊 Stats Screen
- Quiz history and performance metrics
- Topic-wise performance analysis
- Visual charts and progress indicators
- Achievement tracking

### 🔍 Explore Screen
- Browse topics by category
- Daily challenges and goals
- Random quiz suggestions
- Trending topics

### ⚙️ Settings Screen
- Theme switcher (Light/Dark mode)
- Quiz difficulty and question count settings
- Notification preferences
- Sound and haptic feedback options

## Design

### Theme
- **Light Mode**: Sky blue and white theme
- **Dark Mode**: Sky blue and black theme
- **Font**: Montserrat throughout the app
- **Navigation**: Collapsible drawer with top-left menu icon

### Colors
- Primary: `#3498DB` (Sky Blue)
- Secondary: `#87CEEB` (Light Sky Blue)
- Background: `#F0F8FF` (Light) / `#1A1A1A` (Dark)
- Surface: `#2C3E50` (Dark mode cards)

## Technical Details

### Architecture
- **State Management**: Provider pattern
- **Local Storage**: SharedPreferences for quiz results and settings
- **AI Integration**: Google Gemini API for quiz generation
- **Navigation**: Custom drawer with bottom navigation

### Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1
  shared_preferences: ^2.2.2
  google_generative_ai: ^0.3.0
  fl_chart: ^0.66.2
  animated_text_kit: ^4.2.2
```

### File Structure
```
lib/
├── main.dart                 # App entry point
├── screens/
│   ├── home.dart            # Home screen
│   ├── quiz.dart            # Quiz interface
│   ├── stats.dart           # Statistics screen
│   ├── explore.dart         # Topic exploration
│   └── settings.dart        # App settings
├── services/
│   ├── theme_provider.dart  # Theme management
│   ├── gemini_service.dart  # AI quiz generation
│   └── data_storage.dart    # Local data storage
└── models/
    └── (quiz-related models)
```

## Setup Instructions

### 1. Clone the Repository
```bash
git clone <repository-url>
cd quizle
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Configure Gemini API
1. Get your API key from [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Replace `YOUR_GEMINI_API_KEY` in `lib/services/gemini_service.dart`
3. Uncomment the real API implementation in the service

### 4. Add Montserrat Font
Place Montserrat font files in `assets/fonts/`:
- `Montserrat-Regular.ttf`
- `Montserrat-Bold.ttf`
- `Montserrat-Medium.ttf`
- `Montserrat-SemiBold.ttf`

### 5. Run the App
```bash
flutter run
```

## Development

### Adding New Features
1. Create new screens in `lib/screens/`
2. Update navigation in `lib/main.dart`
3. Add any new services in `lib/services/`
4. Update theme if needed in `lib/services/theme_provider.dart`

### Mock Data
The app currently uses mock quiz data for development. To use real Gemini API:
1. Uncomment the API implementation in `gemini_service.dart`
2. Add your API key
3. Remove mock data sections

### Local Storage
Quiz results and user stats are stored locally using SharedPreferences. The data structure includes:
- Quiz history with scores and timestamps
- User statistics and achievements
- App settings and preferences

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- Google Gemini API for AI quiz generation
- Flutter team for the amazing framework
- Montserrat font by Julieta Ulanovsky

---

**Quizle** - Making learning fun with AI-powered quizzes! 🎓✨