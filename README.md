# 📷 AI Scanner - Smart Recognition App
<p align="center">
  <img src="assets/images/scan.png" alt="Scanner Logo" width="400" />
</p
A powerful AI-powered scanner application built with Flutter & Gemini AI.

**AI Scanner** is a smart mobile application that allows users to capture images and instantly analyze them using Google's Gemini AI. It identifies objects, provides detailed descriptions, and maintains a history of your scans.

The app focuses on speed, accuracy, and a premium user experience with support for dark mode and multiple languages.

## 🔑 Highlights

*   🤖 **AI Object Identification** (Powered by Google Gemini)
*   📷 **Smart Camera Integration**
*   📜 **Scan History & Management**
*   🌙 **Dark & Light Mode Support**
*   🌍 **Multi-language Support (English & Arabic)**
*   ⚡ **Real-time Image Analysis**
*   🎨 **Modern & Responsive UI**

## 📸 Screenshots / Preview

| Home Screen | Scan Result | History |
|:---:|:---:|:---:|
| <img src="assets/images/home.jpg" width="200" alt="Home"> | <img src="assets/images/history.jpg" width="200" alt="Result"> | <img src="assets/images/result.jpg" width="200" alt="History"> |

## 🏗️ Architecture Overview

The project follows a feature-based clean architecture for scalability and maintainability.

```text
lib/
├─ core/
│  ├─ di/          # Dependency Injection
│  ├─ theme/       # App Theme & Colors
│  └─ utils/       # Constants & Helpers
│
├─ feuture/        # Feature Modules
│  ├─ home/        # Camera & Scanning Logic
│  ├─ history/     # Scan History
│  └─ result/      # Analysis Results
│
└─ main.dart
```

This structure ensures separation of concerns and facilitates testing and maintenance.

## 🧩 Tech Stack

*   **Framework:** Flutter & Dart
*   **AI Engine:** Google Generative AI (Gemini)
*   **State Management:** BloC / Cubit
*   **Dependency Injection:** GetIt
*   **Local Storage:** Shared Preferences
*   **Camera:** Flutter Camera Plugin
*   **Networking:** HTTP

## 🎯 Design & UX Decisions

*   **⚡ Optimized Camera Feed:** The camera preview is optimized for low latency and high performance.
*   **🌙 Centralized Theme Management:** Smooth switching between Light and Dark modes using a centralized `ThemeCubit`.
*   **🚀 Efficient State Management:** Cubits are used to handle complex logic like image processing and history management efficiently.
*   **🌍 Localization:** Built-in support for Arabic and English layouts and text.

## 🚀 Getting Started

### 📋 Prerequisites

*   Flutter SDK (stable)
*   VS Code or Android Studio
*   API Key for Google Gemini

### Quick setup

```bash
# Clone the repository
git clone https://github.com/YourUsername/scaner.git
cd scaner

# Install dependencies
flutter pub get

# Run the app
flutter run
```

## 🛠️ Common commands

```bash
# Analyze code
flutter analyze

# format code
dart format .

# Build APK
flutter build apk --release
```

## 📣 Contributing

1.  Fork the repo
2.  Create a feature branch
3.  Open a PR with description

## 📬 Contact

For any inquiries, please contact the development team.
