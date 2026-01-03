# 🥗 Health & Fitness Tracker

[![Flutter Version](https://img.shields.io/badge/Flutter-^3.5.3-blue.svg?logo=flutter)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Supported-orange.svg?logo=firebase)](https://firebase.google.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

**Health & Fitness Tracker** is a comprehensive mobile application built with Flutter and Firebase, designed to empower users, fitness experts, and nutritionists to manage health goals, track workouts, and share specialized plans in real-time.

---

## 📖 Table of Contents
- [Features](#-features)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Installation](#-installation)
- [Usage](#-usage)
- [Configuration](#-configuration)
- [Dependencies](#-dependencies)
- [Contributing](#-contributing)
- [License](#-license)
- [Acknowledgements](#-acknowledgements)

---

## ✨ Features

### 👤 For Users
- **Personalized Goal Tracking**: Set and monitor fitness and nutrition milestones.
- **Workout & Nutrition Plans**: View and follow plans curated by experts.
- **Location-Based Services**: Integrated maps for tracking outdoor activities.
- **Media Support**: Watch exercise videos directly within the app.
- **QR Code Integration**: Easily share or access health profiles via QR.

### 🏋️ For Fitness & Nutrition Experts
- **Plan Creation**: Dedicated dashboards for creating and managing custom workout and meal plans.
- **Progress Monitoring**: Track client engagement and plan effectiveness.
- **Multimedia Integration**: Upload images and videos to guide users through exercises.

### 🛡️ For Admins
- **User Management**: Oversee app activity and manage user/expert roles.
- **App Configuration**: Global settings and maintenance controls.

---

## 🛠 Tech Stack

- **Framework**: [Flutter](https://flutter.dev) (UI Development)
- **Backend/Database**: [Firebase](https://firebase.google.com/) (Authentication, Cloud Firestore)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **Imaging & Media**: `image_picker`, `video_player`
- **Geo-Services**: `geolocator`, `google_maps_flutter`
- **UI Enhancements**: `animated_text_kit`, `modal_progress_hud_nsn`

---

## 📂 Project Structure

```text
lib/
├── main.dart                # Application entry point
├── firebase_options.dart     # Firebase configuration
├── models/                  # Data models (User, Plan, etc.)
├── screens/                 # UI Screens grouped by role
│   ├── auth_screens/        # Login, Signup, OTP
│   ├── admin_sccrens/       # Admin dashboards
│   ├── fitness_expert/      # Fitness plan creation
│   ├── nutrition_expert/    # Nutrition plan creation
│   ├── user_screens/        # User home and plan views
│   └── splash_screen/       # Initial loading screen
├── services/                # Backend & API services
├── widgets/                 # Reusable UI components
├── statics/                 # App constants and colors
└── functions/               # Utility functions (Size helpers, etc.)
```

---

## 🚀 Installation

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (^3.5.3)
- [Dart SDK](https://dart.dev/get-dart)
- [Firebase Account](https://console.firebase.google.com/)

### Steps
1. **Clone the Repository**
   ```bash
   git clone https://github.com/MahmouddSalama/health_and_fitness_tracker.git
   cd health_and_fitness_tracker
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   - Create a new Project in Firebase Console.
   - Run `flutterfire configure` to set up your `firebase_options.dart`.
   - Enable **Authentication** (Email/Password) and **Cloud Firestore**.

4. **Run the Application**
   ```bash
   flutter run
   ```

---

## 💡 Usage
1. **Launch**: Open the app to see the animated splash screen.
2. **Auth**: Sign up as a User or apply for an Expert role.
3. **Explore**: 
   - Users can browse exercise and nutrition plans.
   - Experts can use the "Add Plan" forms to create content.
4. **Interact**: Use the map for location services and watch videos for exercise guidance.

---

## ⚙️ Configuration
The app uses Firebase for all backend services. Sensitive information like API keys for Google Maps should be configured in:
- `android/app/src/main/AndroidManifest.xml`
- `ios/Runner/AppDelegate.swift`

---

## 📦 Dependencies
Key libraries used in this project:
- `firebase_core`: ^3.10.1
- `cloud_firestore`: ^5.6.2
- `google_maps_flutter`: ^2.5.0
- `provider`: (latest)
- `video_player`: ^2.9.2

Full list available in [requirements.txt](./requirements.txt).

---

## 🤝 Contributing
Contributions are what make the open-source community such an amazing place to learn, inspire, and create.
1. Fork the Project.
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`).
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`).
4. Push to the Branch (`git push origin feature/AmazingFeature`).
5. Open a Pull Request.

---

## 📜 License
Distributed under the MIT License. See `LICENSE` for more information.

---

## 🙌 Acknowledgements
- [Flutter Team](https://flutter.dev)
- [Firebase Team](https://firebase.google.com/)
- [Icons8](https://icons8.com) for initial assets.
- [Google Fonts](https://fonts.google.com)

---
Developed with ❤️ by [MahmouddSalama](https://github.com/MahmouddSalama)
