# 🚚 Truck Trip Manager

A professional Flutter application for truck companies to manage trips, track revenue, calculate expenses, and generate PDF reports. Built with Clean Architecture, GetX state management, and Firebase backend.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)

---

## 📱 Screenshots

> Add your app screenshots here

---

## ✨ Features

### 🔐 Authentication
- Email/Password login and registration
- Password reset via email
- Account deletion with data cleanup
- Secure session management with Firebase Auth

### 🚛 Trip Management
- **Add trips** with complete details (load number, broker, pickup, dropoff, rates, expenses)
- **Edit trips** - Modify existing trip information
- **Delete trips** - Remove unwanted records
- **Mark as completed** - Swipe left to complete trips
- **Date range filtering** - View trips for specific periods
- **Real-time calculations** - Automatic profit breakdown

### 💰 Financial Tracking
- Total revenue calculation
- Expense tracking (fuel, other expenses)
- Driver salary calculation (configurable %)
- Factoring fee calculation (configurable %)
- Broker commission tracking
- Net profit calculations
- Summary dashboard with revenue/expense/profit cards

### 📄 PDF Report Generation
- **Single trip reports** - Detailed breakdown with professional layout
- **Bulk reports** - Generate reports for date ranges
- Excel-style tabular format
- Expense categorization
- Profit margins and breakdowns
- Share and print capabilities

### ⚙️ Settings & Configuration
- **Percentage configuration**
    - Driver salary percentage
    - Owner/Fleet percentage
    - Broker commission percentage
    - Factoring fee percentage
- **Theme switching** - Toggle between Dark and Light modes
- **Profile management** - Update user preferences

### 🎨 UI/UX
- Clean, modern, and professional design
- Dark and Light theme support
- Smooth animations and transitions
- Swipe gestures for quick actions
- Bottom navigation for easy access
- Responsive design for all screen sizes
- Material Design 3 components

---

## 🏗️ Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── main.dart
├── app/
│   └── bindings/
│       └── initial_binding.dart
├── core/
│   ├── constants/
│   │   └── app_strings.dart
│   ├── routes/
│   │   ├── app_routes.dart
│   │   └── app_pages.dart
│   ├── theme/
│   │   ├── app_theme.dart
│   │   ├── app_colors.dart
│   │   └── app_text_styles.dart
│   ├── utils/
│   │   ├── validators.dart
│   │   └── date_helper.dart
│   └── widgets/
│       ├── custom_button.dart
│       ├── custom_text_field.dart
│       └── loading_widget.dart
├── data/
│   ├── models/
│   │   ├── trip_model.dart
│   │   └── user_profile_model.dart
│   ├── repositories/
│   │   ├── auth_repository.dart
│   │   ├── trip_repository.dart
│   │   └── profile_repository.dart
│   └── services/
│       ├── auth_service.dart
│       ├── firestore_service.dart
│       └── pdf_service.dart
└── modules/
    ├── auth/
    │   ├── login/
    │   ├── signup/
    │   └── forgot_password/
    ├── home/
    ├── trips/
    │   ├── add_trip/
    │   ├── trip_details/
    │   └── completed_trips/
    └── settings/
```

### Architecture Layers

#### **Presentation Layer**
- Controllers (GetX)
- Screens (UI)
- Widgets

#### **Domain Layer**
- Models
- Business Logic

#### **Data Layer**
- Repositories
- Services
- API/Firebase Integration

---

## 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| **Flutter** | Cross-platform mobile framework |
| **GetX** | State management, routing, dependency injection |
| **Firebase Auth** | User authentication |
| **Cloud Firestore** | NoSQL database for trips and profiles |
| **PDF Package** | PDF document generation |
| **Printing Package** | PDF preview and sharing |
| **Flutter Slidable** | Swipe actions |
| **Intl** | Date formatting and internationalization |

---

## 📋 Prerequisites

Before you begin, ensure you have:

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / Xcode (for emulators)
- Firebase account
- Git

Check your Flutter installation:
```bash
flutter doctor
```

---

## 🚀 Installation

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/truck-trip-manager.git
cd truck-trip-manager
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Firebase Setup

#### Create Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add Project"
3. Follow the setup wizard

#### Add Flutter App to Firebase
```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
flutterfire configure
```

#### Enable Firebase Services
1. **Authentication**
    - Go to Firebase Console → Authentication
    - Click "Get Started"
    - Enable "Email/Password" provider

2. **Cloud Firestore**
    - Go to Firebase Console → Firestore Database
    - Click "Create Database"
    - Start in **Production Mode**
    - Choose your region

#### Update Firestore Security Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Trips collection
    match /trips/{tripId} {
      allow read, write: if request.auth != null && 
                           resource.data.userId == request.auth.uid;
      allow create: if request.auth != null;
    }
  }
}
```

### 4. Run the App

```bash
# Run on connected device/emulator
flutter run

# Run in release mode
flutter run --release
```

---

## 📦 Dependencies

Add these to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State Management
  get: ^4.6.6
  
  # Firebase
  firebase_core: ^2.24.2
  firebase_auth: ^4.16.0
  cloud_firestore: ^4.14.0
  
  # UI Components
  intl: ^0.18.1
  flutter_slidable: ^3.0.1
  
  # PDF Generation
  pdf: ^3.10.7
  printing: ^5.11.1
  path_provider: ^2.1.1
  
  # Charts (Optional)
  fl_chart: ^0.65.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
```

---

## 📖 Usage Guide

### First Time Setup

1. **Create Account**
    - Launch the app
    - Tap "Sign Up"
    - Enter email and password
    - Click "Sign Up"

2. **Configure Settings**
    - Navigate to Settings (bottom right)
    - Set your percentage configurations:
        - Driver Salary % (default: 31%)
        - Owner/Fleet % (default: 50%)
        - Broker Commission % (default: 0%)
        - Factoring Fee % (default: 2.75%)
    - Tap "Save Configuration"

### Adding a Trip

1. Tap the **"+ Add Trip"** floating button
2. Fill in the details:
    - Load Number
    - Broker Name
    - Pickup Location
    - Dropoff Location
    - Total Rate ($)
    - Fuel Expense ($)
    - Other Expenses ($)
    - Select Date
3. Tap **"Add Trip"**

### Managing Trips

- **View Details**: Tap on any trip card
- **Edit Trip**: Open trip details → Tap edit icon
- **Delete Trip**: Swipe left → Tap "Delete"
- **Mark Complete**: Swipe left → Tap "Complete"
- **Filter by Date**: Tap "Select Date Range" button

### Generating Reports

#### Single Trip Report
1. Open trip details
2. Tap "Generate PDF Report"
3. Preview, print, or share

#### Bulk Report
1. From home screen, select date range
2. Tap PDF icon in app bar
3. Report includes all trips in date range

### Viewing Completed Trips

1. Tap "Completed" in bottom navigation
2. View all completed trips
3. Tap any trip to see details

---

## 🎨 Customization

### Theme Colors

Edit `lib/core/theme/app_colors.dart`:

```dart
class AppColors {
  // Change primary color
  static const Color primaryLight = Color(0xFF2563EB); // Blue
  static const Color primaryDark = Color(0xFF3B82F6);
  
  // Add custom colors
  static const Color customColor = Color(0xFF..);
}
```

### Default Percentages

Edit `lib/data/models/user_profile_model.dart`:

```dart
UserProfile({
  required this.userId,
  this.driverSalaryPercent = 31.0,  // Change default
  this.ownerPercent = 50.0,         // Change default
  this.brokerPercent = 0.0,         // Change default
  this.factoringPercent = 2.75,    // Change default
  required this.updatedAt,
});
```

### PDF Layout

Customize PDF design in `lib/data/services/pdf_service.dart`

---

## 🔒 Security Best Practices

1. **Never commit Firebase config files** to public repositories
2. **Use Firestore Security Rules** to protect user data
3. **Enable App Check** for production apps
4. **Regularly update dependencies** for security patches

---

## 🐛 Troubleshooting

### Common Issues

**Issue**: Firebase not initialized
```bash
# Solution: Run flutterfire configure again
flutterfire configure
```

**Issue**: Build fails on iOS
```bash
# Solution: Update pods
cd ios
pod install
cd ..
```

**Issue**: Firestore permission denied
```
# Solution: Check Firestore security rules
# Ensure user is authenticated
# Verify userId matches in rules
```

**Issue**: PDF generation fails
```bash
# Solution: Add permissions in AndroidManifest.xml
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
```

---

## 📱 Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| Android | ✅ Supported | API 21+ |
| iOS | ✅ Supported | iOS 12+ |
| Web | ⚠️ Partial | Firebase works, PDF needs adjustment |
| Desktop | ⚠️ Not tested | May require additional setup |

---

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Coding Standards
- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Use meaningful variable names
- Add comments for complex logic
- Write unit tests for business logic

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

```
MIT License

Copyright (c) 2024 Your Name

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 👨‍💻 Author

**Your Name**
- GitHub: [@yourusername](https://github.com/yourusername)
- Email: your.email@example.com
- LinkedIn: [Your Name](https://linkedin.com/in/yourprofile)

---

## 🙏 Acknowledgments

- [Flutter Team](https://flutter.dev) - Amazing framework
- [GetX](https://pub.dev/packages/get) - Powerful state management
- [Firebase](https://firebase.google.com) - Backend services
- [PDF Package](https://pub.dev/packages/pdf) - PDF generation
- Community contributors and testers

---

## 📈 Roadmap

### Version 1.0.0 (Current)
- ✅ Basic trip management
- ✅ PDF report generation
- ✅ User authentication
- ✅ Settings configuration

### Version 1.1.0 (Planned)
- [ ] Cloud backup/restore
- [ ] Multi-currency support
- [ ] Export to Excel
- [ ] Trip templates
- [ ] Notification reminders

### Version 1.2.0 (Future)
- [ ] Multi-driver support
- [ ] Fleet management
- [ ] Analytics dashboard
- [ ] Mobile web version
- [ ] API integration for load boards

---

## 📞 Support

If you encounter any issues or have questions:

1. Check the [Troubleshooting](#-troubleshooting) section
2. Search existing [Issues](https://github.com/yourusername/truck-trip-manager/issues)
3. Create a new issue with:
    - Detailed description
    - Steps to reproduce
    - Screenshots (if applicable)
    - Device/OS information

---

## ⭐ Show Your Support

If this project helped you, please give it a ⭐ on GitHub!

---

## 📊 Project Status

![Build Status](https://img.shields.io/badge/build-passing-brightgreen)
![Version](https://img.shields.io/badge/version-1.0.0-blue)
![License](https://img.shields.io/badge/license-MIT-green)

**Last Updated**: November 2024

---

<div align="center">
  <strong>Built with ❤️ using Flutter</strong>
</div>