# 🌤️ Weather & Mood Tracking App

A comprehensive Flutter application that combines weather information with mood tracking and workout planning features. Built with modern Flutter architecture and clean code practices.

## 📱 Features

- **Weather Integration**: Real-time temperature display with weather icons
- **Mood Tracking**: Interactive mood wheel with 4 emotional states (Peaceful, Happy, Content, Calm)
- **Workout Planning**: Calendar-based workout scheduling and tracking
- **Health Insights**: Weight, calories, and hydration tracking dashboard
- **Responsive Design**: Adaptive layouts for different screen sizes
- **Dark Theme**: Modern dark UI with custom color schemes

## 🛠️ Dependencies Used & Why

### Core Dependencies
- **`get: ^4.6.6`** - State management, routing, and dependency injection. Provides reactive programming with GetX controllers and easy navigation.
- **`flutter_svg: ^2.0.16`** - SVG image rendering for scalable icons and graphics throughout the app.
- **`cached_network_image: ^3.4.1`** - Efficient image caching and loading for network images with placeholder support.
- **`shared_preferences: ^2.3.4`** - Local data persistence for user settings, mood history, and app preferences.
- **`connectivity_plus: ^6.1.1`** - Network connectivity monitoring to handle offline/online states gracefully.
- **`calendar_date_picker2: ^1.1.8`** - Advanced calendar widget for workout scheduling and date selection.

### Flutter SDK
- **`flutter_localizations`** - Internationalization support for multi-language app capabilities.

## 📁 Project Structure

```
lib/
├── core/                           # Core utilities and app configuration
│   ├── app_export.dart           # Centralized exports and app initialization
│   ├── network/                  # Network connectivity and API handling
│   └── utils/                    # Utility functions (logging, preferences, etc.)
├── presentation/                 # UI layer with screens and controllers
│   ├── home_screen/             # Main dashboard with weather and insights
│   ├── mood_calm_page/          # Mood tracking with interactive wheel
│   ├── calendar_bottomsheet/    # Date picker modal
│   ├── training_calendar_screen/ # Workout planning and scheduling
│   ├── main_navigation_screen/  # Bottom navigation controller
│   └── app_navigation_screen/   # App-wide navigation
├── widgets/                      # Reusable UI components
│   ├── app_bar/                 # Custom app bar components
│   ├── custom_bottom_bar.dart   # Bottom navigation bar
│   └── custom_image_view.dart  # Enhanced image widget
├── theme/                       # App theming and styling
│   ├── app_decoration.dart     # Custom decorations and borders
│   ├── custom_button_style.dart # Button styling
│   └── custom_text_style.dart  # Typography system
├── routes/                      # Navigation routing configuration
└── localization/               # Multi-language support
```

### Directory Purposes
- **`core/`**: Contains app-wide utilities, network handling, and configuration
- **`presentation/`**: Houses all UI screens, controllers, and business logic
- **`widgets/`**: Reusable components following Flutter best practices
- **`theme/`**: Centralized styling system for consistent UI
- **`routes/`**: Navigation configuration and route management
- **`localization/`**: Internationalization support for global users


## 📹 App Demo Video

[🎥 Watch App Video](https://drive.google.com/file/d/1KKsuiUmTJJgGucaeCIZGh2RIgSgFHPIL/view?usp=sharing)
*Complete walkthrough of app features and user interactions*

## 📱 Download APK

[⬇️ Download APK for Android](https://drive.google.com/file/d/1NlGmYds7j9U7lr2pJJSBQLywCPOf5UyL/view?usp=sharing)
*Ready-to-install APK for Android devices*

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.6.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android device or emulator

### Installation
1. Clone the repository
```bash
git clone https://github.com/muneeb1234567898765432/TestApp.git
cd weather-mood-app
```

2. Install dependencies
```bash
flutter pub get
```

3. Run the app
```bash
flutter run
```

## 🏗️ Architecture

- **State Management**: GetX for reactive programming
- **Navigation**: GetX routing for type-safe navigation
- **UI**: Material Design 3 with custom theming
- **Responsive**: Sizer package for adaptive layouts
- **Clean Code**: Separation of concerns with controllers, models, and views

## 📧 Submission

**GitHub Repository**: (https://github.com/muneeb1234567898765432/TestApp.git)

**Contact**: muneeb6550@gmail.com

---