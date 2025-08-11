# BandhanAgriTech Object Detection Flutter App

A modern Flutter mobile application for real-time object detection using YOLOv8 backend API. Features clean Material 3 UI, authentication, and seamless image analysis.

## Features

- 🔐 **Authentication System** - Secure login with validation
- 📸 **Image Capture** - Camera and gallery integration
- 🔍 **Object Detection** - YOLOv8 powered analysis
- 📊 **Results Display** - Confidence scores and object names
- 🎨 **Modern UI** - Material 3 design with responsive layout
- ⚡ **State Management** - Provider pattern implementation

## Screenshots

The app includes:
- Clean login screen with demo credentials
- Image selection from camera/gallery
- Real-time analysis with loading indicators
- Detailed results with confidence percentages
- Responsive card-based layout

## Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK
- Android Studio / VS Code
- Android device or emulator
- YOLOv8 backend API (optional - includes mock data)

## Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd yolov8_object_detection_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## Demo Credentials

Use these hardcoded credentials to test the app:

- **Email:** `test@example.com`
- **Password:** `123456`

## Backend API Configuration

The app is configured to work with a YOLOv8 backend API:

- **Base URL:** `https://your-backend-url.com`
- **Endpoint:** `POST /predict`
- **Format:** Multipart form-data with image file
- **Response:** JSON array of objects with `name` and `confidence`

### Example API Response
```json
[
  { "name": "person", "confidence": 0.87 },
  { "name": "car", "confidence": 0.92 },
  { "name": "bicycle", "confidence": 0.76 }
]
```

## Project Structure

```
yolov8_object_detection_app/
├── lib/
│   ├── main.dart                 # App entry point with Material 3 theme
│   ├── screens/
│   │   ├── login_screen.dart     # Authentication UI
│   │   └── detection_screen.dart # Main detection interface
│   ├── services/
│   │   ├── api_service.dart      # YOLOv8 API communication
│   │   └── auth_service.dart     # Authentication logic
│   ├── widgets/
│   │   ├── custom_button.dart    # Reusable button components
│   │   └── image_preview.dart    # Image display widgets
│   ├── models/
│   │   └── detection_result.dart # Data models
│   ├── utils/
│   │   └── constants.dart        # App constants and theme
│   └── providers/
│       └── detection_provider.dart # State management
├── assets/
│   └── logo.png                  # App logo
├── pubspec.yaml                  # Dependencies
└── README.md                     # This file
```

## Dependencies

- **flutter**: SDK
- **image_picker**: ^1.0.4 - Camera/gallery access
- **http**: ^1.1.0 - API communication
- **provider**: ^6.0.5 - State management
- **flutter_spinkit**: ^5.2.0 - Loading animations

## Usage

1. **Login**
   - Launch the app
   - Use demo credentials or enter your own
   - Tap "Sign In" to authenticate

2. **Select Image**
   - Choose "Camera" to take a new photo
   - Choose "Gallery" to select existing image
   - Preview appears in the image container

3. **Analyze**
   - Tap "Analyze" button
   - Wait for processing (loading animation)
   - View results with confidence scores

4. **Results**
   - Objects listed by confidence (highest first)
   - Color-coded confidence indicators
   - Tap refresh to clear and start over

## Configuration

### API Endpoint
Update the backend URL in `lib/utils/constants.dart`:
```dart
static const String baseUrl = 'https://your-backend-url.com';
```

### Authentication
Modify credentials in `lib/utils/constants.dart`:
```dart
static const String validEmail = 'your@email.com';
static const String validPassword = 'yourpassword';
```

### Theme Colors
Customize the app theme in `lib/utils/constants.dart`:
```dart
static const Color primaryColor = Color(0xFF4A90E2);
```

## Mock Data

When the backend API is unavailable, the app automatically returns mock detection results for testing:
- person (87% confidence)
- car (92% confidence)
- bicycle (76% confidence)
- dog (83% confidence)

## Troubleshooting

### Common Issues

1. **Image picker not working**
   - Ensure camera permissions are granted
   - Check device camera functionality

2. **API connection failed**
   - Verify backend URL is correct
   - Check network connectivity
   - App will show mock data if API unavailable

3. **Build errors**
   - Run `flutter clean` and `flutter pub get`
   - Ensure Flutter SDK is up to date

## Development

### Adding New Features
1. Create new widgets in `lib/widgets/`
2. Add services in `lib/services/`
3. Update providers for state management
4. Follow Material 3 design guidelines

### Testing
- Unit tests for services and models
- Widget tests for UI components
- Integration tests for user flows

## License

This project is for educational and demonstration purposes.

## Support

For issues and questions:
1. Check troubleshooting section
2. Review Flutter documentation
3. Verify backend API configuration

---

**Built with Flutter & YOLOv8** 🚀
