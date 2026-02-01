# 🌾 FarmAI - Smart Agriculture Platform

[![Flutter](https://img.shields.io/badge/Flutter-3.0%2B-blue)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Latest-orange)](https://firebase.google.com)
[![Dart](https://img.shields.io/badge/Dart-3.0%2B-0175C2)](https://dart.dev)

## 📱 Overview

**FarmAI** is an intelligent agriculture management platform that uses AI and real-time weather data to help farmers optimize crop production, detect diseases early, and make data-driven farming decisions.

### Core Mission
Empower farmers with AI-powered insights for sustainable, high-yield agriculture.

---

## 🎯 Key Features

### 1. **Field Management** 🌱
- Create and track multiple fields
- Record crop types and planting dates
- Soil analysis data
- Area/hectare tracking
- Field health percentage
- Disease history logs

### 2. **AI Disease Detection** 🤖
- Real-time crop disease identification using ML Kit
- Camera integration for plant image capture
- Disease severity assessment
- Recommended treatments
- Treatment history
- Early disease warnings

### 3. **Weather Integration** 🌤️
- 7-day weather forecast
- Temperature, humidity, rainfall tracking
- Wind speed and direction
- Irrigation recommendations
- Frost/drought alerts
- Seasonal predictions

### 4. **Pest & Disease Alerts** ⚠️
- Real-time alert system
- Severity levels (low, medium, high)
- Preventive measures
- Alert history
- Historical disease patterns
- Seasonal risk analysis

### 5. **Yield Predictions** 📊
- AI-powered yield forecasting
- Crop performance analytics
- Soil quality analysis
- Historical comparison
- Growth trends
- Production benchmarking

---

## 🏗️ Project Architecture

### Clean Architecture with Features
```
lib/
├── main.dart                          # App initialization
├── firebase_options.dart              # Firebase config
├── config/
│   ├── routes/
│   │   └── app_router.dart           # 9 routes
│   └── theme/
│       └── app_theme.dart            # Material 3 (Green)
├── core/
│   ├── models/
│   │   ├── field_model.dart          # Field data
│   │   └── disease_model.dart        # Disease info
│   ├── services/
│   │   ├── auth_service.dart
│   │   ├── firestore_service.dart
│   │   ├── weather_service.dart      # Weather API
│   │   └── ml_service.dart           # ML Kit
│   └── providers/
│       └── app_providers.dart        # 4+ providers
└── features/
    ├── splash/
    │   └── presentation/pages/splash_page.dart
    ├── auth/
    │   └── presentation/pages/
    │       ├── login_page.dart
    │       └── signup_page.dart
    ├── home/
    │   └── presentation/pages/home_page.dart
    ├── fields/
    │   └── presentation/pages/fields_page.dart
    ├── crop_analysis/
    │   └── presentation/pages/crop_analysis_page.dart
    ├── weather/
    │   └── presentation/pages/weather_page.dart
    ├── alerts/
    │   └── presentation/pages/alerts_page.dart
    └── profile/
        └── presentation/pages/profile_page.dart
```

---

## 🎨 Design System

### Color Palette
- **Primary:** Green (#22C55E)
- **Secondary:** Light Green (#86EFAC)
- **Accent:** Dark Green (#15803D)
- **Alert Red:** #EF4444
- **Alert Yellow:** #FBBF24
- **Alert Blue:** #3B82F6

### Typography
- **Font Family:** Poppins
- **Headlines:** Poppins Bold
- **Body:** Poppins Regular

---

## 🚀 Getting Started

### Prerequisites
```bash
flutter --version  # 3.0+
dart --version    # 3.0+
```

### Installation

#### 1. Navigate to Project
```bash
cd FarmAI_Flutter
```

#### 2. Install Dependencies
```bash
flutter pub get
```

#### 3. Configure Firebase
```
1. Create Firebase project "FarmAI"
2. Download config files
3. Update lib/firebase_options.dart
4. Enable Services:
   - Authentication
   - Firestore
   - Storage
   - ML Kit
```

#### 4. Configure APIs
```
1. Weather API key (OpenWeatherMap or similar)
2. Add to .env file
3. Initialize in weather_service.dart
```

#### 5. Run Application
```bash
flutter run -d chrome    # Web
flutter run              # Android
flutter run -d ios       # iOS
```

---

## 🔐 Firebase & API Setup

### Firestore Database Structure
```
farmers/
├── {userId}
│   ├── email: string
│   ├── name: string
│   ├── farmName: string
│   ├── location: geopoint
│   ├── totalAcres: number
│   ├── avgYield: number
│   └── createdAt: timestamp

fields/
├── {fieldId}
│   ├── userId: string
│   ├── fieldName: string
│   ├── cropType: string (wheat, corn, rice, etc)
│   ├── area: number (hectares)
│   ├── plantedDate: timestamp
│   ├── soilType: string
│   ├── soilPH: number (0-14)
│   ├── status: string (healthy, monitoring, diseased)
│   ├── estimatedYield: number
│   ├── diseaseHistory: array
│   └── healthPercentage: number (0-100)

diseases/
├── {diseaseId}
│   ├── fieldId: string
│   ├── diseaseName: string
│   ├── confidence: number (0-100)
│   ├── severity: string (low, medium, high)
│   ├── detectedDate: timestamp
│   ├── image: string (storage URL)
│   ├── treatments: array
│   ├── treated: boolean
│   └── treatmentDate: timestamp

alerts/
├── {alertId}
│   ├── userId: string
│   ├── fieldId: string
│   ├── alertType: string (disease, pest, weather)
│   ├── severity: string (low, medium, high)
│   ├── message: string
│   ├── actionItems: array
│   ├── read: boolean
│   └── createdAt: timestamp
```

### Weather API Integration
```dart
// Using OpenWeatherMap API
const String weatherApiUrl = 
  'https://api.openweathermap.org/data/2.5/forecast';

// Parameters
{
  'lat': latitude,
  'lon': longitude,
  'appid': apiKey,
  'units': 'metric',
}

// Response includes
{
  'list': [
    {
      'main': {'temp': 25, 'humidity': 60},
      'weather': [{'main': 'Clear'}],
      'wind': {'speed': 5},
      'rain': {'3h': 10},
      'dt': timestamp
    }
  ]
}
```

### ML Kit Image Labeling
```dart
final ImageLabeler imageLabeler = ImageLabeling.getImageLabeler(
  options: ImageLabelerOptions(
    confidenceThreshold: 0.5,
  ),
);

// For disease detection
final InputImage inputImage = InputImage.fromFilePath(imagePath);
final List<ImageLabel> labels = 
  await imageLabeler.processImage(inputImage);

// Check if disease detected
for (ImageLabel label in labels) {
  if (label.text.contains('disease') || 
      label.text.contains('leaf')) {
    // Disease detected
  }
}
```

---

## 📊 Data Models

### Field Model
```dart
class Field {
  final String id;
  final String userId;
  final String fieldName;
  final String cropType;
  final double area;
  final DateTime plantedDate;
  final String soilType;
  final double soilPH;
  final String status;
  final double estimatedYield;
  final List<String> diseaseHistory;
  final double healthPercentage;
  final DateTime createdAt;
}
```

### Disease Model
```dart
class Disease {
  final String id;
  final String fieldId;
  final String diseaseName;
  final double confidence;
  final String severity;
  final DateTime detectedDate;
  final String? imageUrl;
  final List<String> treatments;
  final bool treated;
  final DateTime? treatmentDate;
}
```

---

## 🎮 State Management

### Riverpod Providers
```dart
// User fields
final userFieldsProvider = FutureProvider<List<Field>>((ref) async {
  final user = await ref.watch(userProvider.future);
  return ref.watch(firestoreServiceProvider).getUserFields(user!.id);
});

// Disease analysis for specific field
final diseaseAnalysisProvider = 
  FutureProvider.family<DiseaseAnalysis?, String>((ref, fieldId) async {
    return ref.watch(firestoreServiceProvider)
      .analyzeCropDisease(fieldId);
  });

// Weather data for location
final weatherDataProvider = FutureProvider<WeatherData>((ref) async {
  final user = await ref.watch(userProvider.future);
  return ref.watch(weatherServiceProvider)
    .getWeatherData(user!.location);
});

// Alerts for user
final alertsProvider = StreamProvider<List<Alert>>((ref) async* {
  final user = await ref.watch(userProvider.future);
  yield* ref.watch(firestoreServiceProvider)
    .getUserAlertsStream(user!.id);
});
```

---

## 🧭 Navigation Routes

```dart
GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, __) => SplashPage()),
    GoRoute(path: '/login', builder: (_, __) => LoginPage()),
    GoRoute(path: '/signup', builder: (_, __) => SignupPage()),
    GoRoute(path: '/home', builder: (_, __) => HomePage()),
    GoRoute(path: '/fields', builder: (_, __) => FieldsPage()),
    GoRoute(path: '/analysis', builder: (_, __) => CropAnalysisPage()),
    GoRoute(path: '/weather', builder: (_, __) => WeatherPage()),
    GoRoute(path: '/alerts', builder: (_, __) => AlertsPage()),
    GoRoute(path: '/profile', builder: (_, __) => ProfilePage()),
  ],
);
```

---

## 📱 Screens Overview

### 1. **Splash Screen** 🎬
- App logo with fade animation
- Firebase & API initialization
- 3-second loading

### 2. **Login Screen** 🔐
- Email input
- Password input
- Login button
- Forgot password link
- Sign up link

### 3. **Sign Up Screen** 📝
- Name input
- Email input
- Password
- Confirm password
- Farm name input
- Location picker
- Sign in link

### 4. **Home Screen** 🏠
- Welcome message
- 3 Key stat cards:
  - Total fields (count)
  - Overall farm health (%)
  - Average yield estimate
- 4 Quick action buttons:
  - View Fields
  - Analyze Crop
  - Check Weather
  - View Alerts
- Recent alerts section
- Field health summary

### 5. **Fields Management** 🌱
- List of farmer's fields
- Field cards showing:
  - Field name & crop type
  - Health percentage (circular progress)
  - Area (hectares)
  - Status badge (healthy/monitoring/diseased)
  - "View Details" button
- Add new field button (FAB)
- Field creation form with:
  - Field name
  - Crop type dropdown
  - Area input
  - Soil type selector
  - Soil pH input
  - Plant date picker

### 6. **Crop Analysis** 🔬
- Camera capture button for plant photo
- Image upload option
- Disease detection results showing:
  - Disease name (if detected)
  - Confidence percentage (%)
  - Severity level (low/medium/high)
  - Color-coded severity badges
  - Recommended treatments list
  - "Apply Treatment" button
  - Historical diagnosis list

### 7. **Weather Forecast** 🌤️
- Current weather card showing:
  - Temperature
  - Humidity
  - Wind speed
  - Condition (sunny, rainy, etc)
- 7-day forecast list
- Daily forecast cards:
  - High/low temperature
  - Weather icon
  - Rainfall prediction
  - Humidity percentage
- Irrigation alerts section
- Frost/drought warnings

### 8. **Alerts** ⚠️
- Alert list by severity (High→Low)
- Alert cards showing:
  - Alert type (disease, pest, weather)
  - Severity badge (red/orange/blue)
  - Alert message
  - Field name
  - Recommended actions
  - Date & time
  - Mark as read button
- Filter by alert type
- Clear alerts option

### 9. **Profile Screen** 👤
- Farmer name & avatar
- Email & phone
- Farm name
- Location
- Statistics:
  - Total fields
  - Total acres
  - Average yield
  - Years in farming
- Settings button
- Logout button

---

## 🤖 AI & ML Features

### Image-Based Disease Detection
```dart
// Capture image from camera
final XFile? image = await picker.pickImage(source: ImageSource.camera);

// Process with ML Kit
final InputImage inputImage = InputImage.fromFilePath(image!.path);
final List<ImageLabel> labels = await imageLabeler.processImage(inputImage);

// Match with disease database
final disease = matchDisease(labels);
```

### Weather-Based Alerts
```dart
// Generate alerts based on weather
if (temperature < 0) {
  createAlert('Frost Risk', 'Cover crops');
} else if (rainfall > 50) {
  createAlert('Heavy Rain', 'Check drainage');
} else if (humidity > 80) {
  createAlert('Disease Risk', 'Monitor plants');
}
```

---

## 🧪 Testing

```bash
flutter test
flutter test --coverage
```

---

## 🚀 Deployment

### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
firebase deploy
```

---

## 📊 Key Metrics

| Metric | Value |
|--------|-------|
| Total Screens | 8 |
| Firestore Collections | 4 |
| Riverpod Providers | 4 |
| Lines of Code | 3200+ |

---

**Growing sustainable food with AI! 🌾**

**Last Updated:** February 2026  
**Version:** 1.0.0  
**Status:** Production Ready ✅
