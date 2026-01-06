# NITAG Flutter Task - Project Management App

A Flutter application built as a technical task for **Nitag Capital**, implementing a project management system with clean architecture principles, Cubit state management, and comprehensive task/project tracking features.

## 📱 App Screenshots & Demo

- **App Screenshot Video**: [https://drive.google.com/file/d/1UPLaf7K2mbYk5cDAby26awYej19yqdgV/view?usp=sharing]
- **Test APK**: [https://drive.google.com/file/d/1JCMcp47WnP6VxxTbubPgYHJzAkPXxfv9/view?usp=sharing]

## 👨‍💻 Developer Information

**Developer**: Mohamed Talaat Osman
**Role**: Senior Mobile Developer  
**Email**: [MohamedTalaatOsman@gmail.com](mailto:MohamedTalaatOsman@gmail.com)

## 🏗️ Architecture

This project follows **Clean Architecture** principles with strict separation of concerns:

- **Presentation Layer**: UI widgets and Cubits for state management
- **Domain Layer**: Business logic, entities, and use cases
- **Data Layer**: Repositories, data sources, and models

### State Management
- **Cubit/Bloc** pattern for state management
- Immutable states using Equatable
- Clear separation between UI and business logic

### Key Features

- ✅ Project Management (Create, Update, Delete, Search)
- ✅ Task Management (Create, Update, Delete, Filter by Project)
- ✅ Calendar View with Schedule Timeline
- ✅ Task Scheduling with Date/Time Selection
- ✅ Project Status Tracking (In Progress, Completed, Cancelled)
- ✅ Task Status Tracking (New, In Progress, Completed, Cancelled)
- ✅ Productivity Analytics with Monthly Charts
- ✅ Local Data Persistence using Hive
- ✅ Firebase Authentication

## 🛠️ Tech Stack

- **Flutter SDK**: ^3.9.2
- **State Management**: flutter_bloc ^8.1.6
- **Local Storage**: Hive ^2.2.3
- **Navigation**: go_router ^14.6.2
- **Firebase**: firebase_core, firebase_auth

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants/
│   ├── errors/
│   ├── helpers/         
│   ├── managers/
│   ├── navigation/
│   ├── services/
│   ├── theme/
│   ├── utils/
│   └── widgets/
└── features/
    ├── auth/
    ├── calendar/
    ├── home/
    ├── profile/
    ├── projects/
    └── tasks/
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK ^3.9.2
- Dart SDK
- Android Studio / VS Code
- Firebase project setup

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd nitag_flutter_task
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run code generation (if needed):
```bash
flutter pub run build_runner build
```

4. Run the app:
```bash
flutter run
```

## 📝 Code Quality

- Strict separation of UI and business logic
- All DateTime formatting in `DateTimeHelper`
- All status formatting in `StatusHelper`
- Business logic exclusively in Cubits
- Maximum 150 lines per file
- Meaningful naming conventions
- Follows Dart & Flutter best practices

-----


