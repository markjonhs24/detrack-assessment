# Flutter Location Tracker

A Flutter application that tracks device location at regular intervals, calculates distance from a target location, and displays readings with a modern, aesthetic UI.

## Screenshots

<div align="center">
  <img src="assets/Assesment-1.png" width="300" alt="Location Tracker Main Screen">
  <img src="assets/Assesment-2.png" width="300" alt="Location Tracker with Readings">
</div>

## Features

This application implements all required technical assessment features with a beautiful modern UI:

✅ **Start/Stop Tracking Button** - Toggle location tracking with a single button  
✅ **5-Second Interval Updates** - Automatic location readings every 5 seconds when tracking is active  
✅ **Haversine Distance Calculator** - Accurate distance calculation from target coordinates  
✅ **Data Storage** - Persistent in-memory storage of all location readings  
✅ **Modern UI Display** - Scrollable list showing timestamp, latitude, longitude, and distance with gradient cards  
✅ **Filtering** - Filter readings by "All", "Last 5", "Last 10", "Last 15", or "Last 20"  
✅ **Latest First** - Readings list shows most recent entries at the top  
✅ **Status Card** - Beautiful gradient card showing tracking status and location info  
✅ **Aesthetic Design** - Clean, modern Material Design with smooth animations

## Architecture

### BLoC Pattern

This application uses the **BLoC (Business Logic Component)** pattern with **Freezed** for immutable state management:

- **Events** (`LocationTrackingEvent`): User actions that trigger state changes
  - `StartTracking` - Initiates location tracking
  - `StopTracking` - Halts location tracking
  - `LocationUpdated` - Internal event when new location is received
  - `FilterChanged` - Updates the reading filter

- **State** (`LocationTrackingState`): Immutable representation of the UI state
  - Contains tracking status, target location, readings list, filter selection
  - Includes computed `filteredReadings` getter for efficient list filtering

- **BLoC** (`LocationTrackingBloc`): Business logic coordinator
  - Manages Timer for 5-second intervals
  - Orchestrates location service, distance calculation, and data persistence
  - Emits new states in response to events

### Project Structure

```
lib/
├── bloc/                           # BLoC state management
│   ├── location_tracking_bloc.dart
│   ├── location_tracking_event.dart
│   └── location_tracking_state.dart
├── models/                         # Data models
│   ├── target.dart                 # Target location model
│   └── location_reading.dart       # Location reading model
├── repositories/                   # Data access layer
│   ├── target_repository.dart      # Loads target from JSON
│   └── readings_repository.dart    # In-memory reading storage
├── services/                       # External service wrappers
│   └── location_service.dart       # Geolocator wrapper
├── screens/                        # UI screens
│   └── location_tracking_screen.dart
├── widgets/                        # Reusable widgets
│   ├── location_reading_item.dart  # Individual reading card
│   ├── status_card.dart            # Status and location info
│   ├── filter_control.dart         # Filter dropdown with count
│   └── empty_readings_view.dart    # Empty state display
├── utils/                          # Utility functions
│   └── distance_calculator.dart    # Haversine formula
└── main.dart                       # App entry point
```

### Clean Architecture Principles

- **Separation of Concerns**: UI, business logic, and data layers are clearly separated
- **Dependency Injection**: Repositories and services are provided via `RepositoryProvider`
- **Immutability**: All models and state use Freezed for guaranteed immutability
- **Testability**: Pure functions and dependency injection enable easy unit testing
- **Reusable Components**: Widgets are extracted for better organization and reusability

## Technical Stack

| Category | Technology | Version | Purpose |
|----------|-----------|---------|---------|
| **Framework** | Flutter | 3.27.3 | Cross-platform UI framework |
| **Language** | Dart | 3.6.1 | Programming language |
| **State Management** | flutter_bloc | ^8.1.6 | Reactive state management |
| **Immutability** | freezed | ^2.5.7 | Code generation for immutable classes |
| **Location** | geolocator | ^13.0.2 | GPS location access |
| **Permissions** | permission_handler | ^11.3.1 | Runtime permission management |
| **Formatting** | intl | ^0.19.0 | Date/time formatting |
| **Code Gen** | build_runner | ^2.4.13 | Build system for code generation |

## Setup Instructions

### Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK**: Version 3.27.3 or higher
  - Download from: https://flutter.dev/docs/get-started/install
  - Verify installation: `flutter --version`
- **Dart SDK**: Version 3.6.1 or higher (included with Flutter)
- **Git**: For cloning the repository
- **IDE** (Choose one):
  - Visual Studio Code with Flutter/Dart extensions
  - Android Studio with Flutter plugin
  - IntelliJ IDEA with Flutter plugin

**Platform-Specific Requirements:**

**For Android Development:**
- Android Studio or Android SDK Command-line Tools
- Android SDK Platform API 34 or higher
- Android device with API level 21+ (Android 5.0 Lollipop) or higher
- USB debugging enabled on physical device (if testing on device)

**For iOS Development (macOS only):**
- Xcode 15.0 or higher
- CocoaPods (usually installed with Xcode)
- iOS device with iOS 12.0+ or iOS Simulator
- Apple Developer account (for physical device testing)

### Step-by-Step Installation

#### 1. Clone the Repository

```bash
git clone <repository-url>
cd detrack-assessment
```

#### 2. Verify Flutter Installation

```bash
flutter doctor -v
```

This command checks your environment and displays a report. Resolve any issues marked with ❌ before proceeding.

#### 3. Install Project Dependencies

```bash
flutter pub get
```

This downloads all required packages specified in `pubspec.yaml`.

#### 4. Generate Code (Freezed Models)

The project uses Freezed for code generation. Run:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

**Expected output:** Successfully generated files for models and state classes.

#### 5. Configure Target Location (Optional)

The app uses a mock target location defined in `assets/mock_target.json`:

```json
{
  "id": "001",
  "target_lat": 1.265,
  "target_lng": 103.695
}
```

You can modify these coordinates to test with different target locations.

#### 6. Platform-Specific Setup

**For Android:**

No additional setup required. Permissions are already configured in `AndroidManifest.xml`.

**For iOS:**

Location permission is already configured in `Info.plist`. If you're running on a physical device:

1. Open the project in Xcode:
   ```bash
   open ios/Runner.xcworkspace
   ```
2. Select your development team in Signing & Capabilities
3. Ensure your device is registered

### Running the Application

#### Option 1: Using VS Code

1. Open the project in VS Code
2. Connect your device or start an emulator
3. Press `F5` or click "Run → Start Debugging"
4. Select your target device from the dropdown

#### Option 2: Using Android Studio

1. Open the project in Android Studio
2. Wait for Gradle sync to complete
3. Select your device from the device dropdown
4. Click the Run button (▶️) or press `Shift + F10`

#### Option 3: Using Command Line

**Start an emulator first:**

For Android:
```bash
# List available emulators
emulator -list-avds

# Start an emulator
emulator -avd <emulator-name>
```

For iOS (macOS only):
```bash
# Start iOS Simulator
open -a Simulator

# Or from Xcode: Xcode → Open Developer Tool → Simulator
```

**Run the app:**

```bash
# Run on connected device/emulator
flutter run

# Run on specific device
flutter devices                    # List all connected devices
flutter run -d <device-id>        # Run on specific device

# Run in release mode (better performance)
flutter run --release
```

### First Time Setup - Granting Permissions

When you first launch the app:

1. **Android**: A system dialog will request location permission. Tap "Allow" or "Allow while using the app"
2. **iOS**: A system dialog will request location permission. Tap "Allow While Using App"

**Note**: If you accidentally deny permission, you'll need to enable it manually:
- **Android**: Settings → Apps → Location Tracker → Permissions → Location → Allow
- **iOS**: Settings → Privacy & Security → Location Services → Location Tracker → While Using the App

### Verifying Installation

After successful installation and launch, you should see:

1. ✅ Orange gradient app bar with "Location Tracker" title
2. ✅ Status card showing "Tracking Inactive"
3. ✅ Target location coordinates displayed
4. ✅ Green "Start Tracking" floating action button
5. ✅ Empty state message: "No location readings yet"

### Troubleshooting

**Issue: `flutter: command not found`**
- Solution: Add Flutter to your PATH. See: https://flutter.dev/docs/get-started/install

**Issue: Location not updating on emulator**
- Android: Use Extended Controls (⋮) → Location → Set custom GPS coordinates
- iOS Simulator: Features → Location → Custom Location

**Issue: Permission denied error**
- Android: Check AndroidManifest.xml has location permissions
- iOS: Check Info.plist has NSLocationWhenInUseUsageDescription
- Manually grant permission in device settings

**Issue: Build fails with Freezed errors**
- Run: `flutter pub run build_runner clean`
- Then: `flutter pub run build_runner build --delete-conflicting-outputs`

**Issue: Gradle build fails (Android)**
- Update Android SDK: Android Studio → SDK Manager → Update all
- Check Java version: Java 17 or higher recommended

**Issue: CocoaPods error (iOS)**
```bash
cd ios
pod repo update
pod install
cd ..
flutter run
```

**Issue: "No devices found"**
- Ensure device is connected via USB
- Enable USB debugging (Android) or trust computer (iOS)
- Run: `flutter doctor` to diagnose device connection issues

### Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart

# Run with coverage report
flutter test --coverage

# View coverage report (requires lcov)
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

## How to Run
## Usage

### Getting Started

1. **Launch the App**: Open the application on your device or emulator

2. **Grant Location Permission**: 
   - On first launch, a system dialog will request location access
   - Tap "Allow" (Android) or "Allow While Using App" (iOS)
   - This is required for the app to track your location

3. **Review Initial Screen**:
   - **App Bar**: Orange gradient header with filter menu icon (when readings exist)
   - **Status Card**: Shows tracking status, target location, and current location (when active)
   - **Empty State**: Displays helpful message when no readings exist
   - **Floating Button**: Green "Start Tracking" button at bottom-right

### Using the App

**Starting Location Tracking:**
1. Tap the green "Start Tracking" floating button
2. Status card indicator turns green with glow effect
3. New readings appear automatically every 5 seconds
4. Latest reading is always at the top with "LATEST" badge

**Viewing Location Readings:**

Each reading card displays:
- **Reading Number**: Shows chronological order (higher = more recent)
- **LATEST Badge**: Green label on the most recent reading
- **Timestamp**: Date and time in "MMM dd, yyyy HH:mm:ss" format
- **Coordinates**: 
  - Latitude (orange icon) and Longitude (teal icon) side by side
  - Displayed with 6 decimal places for precision
- **Distance**: Calculated distance from target in meters (< 1 km) or kilometers

**Filtering Readings:**
1. Tap the filter icon in the app bar (top-right)
2. Select from dropdown menu:
   - **All Readings**: Shows complete history
   - **Last 5**: Most recent 5 readings
   - **Last 10**: Most recent 10 readings
   - **Latest Only**: Shows only the most recent reading
   - **Last 2**: Most recent 2 readings
3. Active filter is highlighted in orange
4. Count badge shows number of readings displayed
5. Filter persists until you change it or stop tracking

**Understanding the Status Card:**

The status card dynamically updates to show:
- **Tracking Status**: 
  - Inactive (gray dot): Not currently tracking
  - Active (green dot with glow): Actively tracking location
- **Target Location**: 
  - Red pin icon with coordinates
  - Shows your destination point
  - Loaded from `assets/mock_target.json`
- **Current Location** (when tracking):
  - Blue location icon with your current coordinates
  - Updates with each new reading
- **Distance Badge** (when tracking):
  - Purple badge showing distance from target
  - Format: "X.XX km" or "XXX m"

**Stopping Location Tracking:**
1. Tap the red "Stop" floating button
2. Status indicator turns gray
3. No new readings are added
4. Existing readings remain visible
5. You can restart tracking anytime

### Tips for Best Experience

**📍 For Accurate Results:**
- Use the app outdoors with clear sky view
- GPS accuracy is better in open spaces
- Avoid using in buildings with thick walls or underground

**📱 Testing on Emulator:**
- **Android Emulator**: Use Extended Controls (⋮) → Location to set custom coordinates
- **iOS Simulator**: Features → Location → Custom Location or select a city
- Manually change coordinates to simulate movement

**🔋 Battery Considerations:**
- Location tracking uses GPS, which consumes battery
- Stop tracking when not in use
- Consider using "power saving" location mode for longer sessions

**🎯 Understanding Distance:**
- Distance is calculated using the Haversine formula
- Accounts for Earth's curvature (great-circle distance)
- More accurate than straight-line calculations
- Distance in meters when < 1 km, kilometers otherwise

### Example Workflow

1. **Launch App** → Grant location permission
2. **Tap "Start Tracking"** → Green status indicator appears
3. **Wait 5 seconds** → First reading appears with "LATEST" badge and Reading #1
4. **Wait 5 more seconds** → Second reading appears at top (Reading #2), first becomes Reading #1
5. **Filter readings** → Tap filter icon → Select "Last 5"
6. **Watch distance change** → As you move, distance to target updates
7. **Stop tracking** → Tap "Stop" button → Status turns gray, readings preserved
8. **Review history** → Scroll through all captured readings

### Common Scenarios

**Scenario: Permission Denied**
- App shows permission error
- Go to device Settings → Apps → Location Tracker → Permissions
- Enable Location permission
- Restart the app

**Scenario: No Readings Appearing**
- Check status indicator is green (tracking active)
- Verify location permission is granted
- On emulator: Set custom location in device settings
- On device: Ensure GPS is enabled

**Scenario: Inaccurate Readings**
- Move to an area with better GPS signal
- Wait a few minutes for GPS to stabilize
- Check if device GPS accuracy is set to "High accuracy"

**Scenario: Want to Change Target Location**
- Edit `assets/mock_target.json` file
- Change `target_lat` and `target_lng` values
- Hot reload the app (`r` in terminal) or restart
- New target coordinates will be loaded

### Running Tests

## UI Design Highlights

- **Gradient Backgrounds**: Beautiful color gradients on cards and status indicators
- **Smooth Animations**: Animated status indicator with glow effect when tracking
- **Icon Integration**: Meaningful icons throughout for better visual communication
- **Modern Cards**: Rounded corners, subtle shadows, and proper spacing
- **Color Coding**: 
  - Blue for general info and readings
  - Green for active tracking status
  - Red for target location and stop button
  - Purple for distance information
  - Orange/Teal for coordinates
- **Easy to Read**: Clear typography hierarchy and proper contrast
- **Responsive Layout**: Adapts well to different screen sizes

## Technical Decisions

### Mock Backend Implementation

The "backend endpoint" is simulated using a **static JSON file** (`assets/mock_target.json`):

```json
{
  "id": "001",
  "target_lat": 1.265,
  "target_lng": 103.695
}
```

**Rationale**:
- Meets requirement for mock backend without unnecessary network complexity
- Loaded via `rootBundle.loadString()` to simulate asynchronous data fetching
- Easy to modify target coordinates for testing different locations
- Demonstrates JSON parsing and error handling

### Distance Calculation

**Haversine Formula** was chosen for distance calculation:

```
a = sin²(Δφ/2) + cos φ₁ ⋅ cos φ₂ ⋅ sin²(Δλ/2)
c = 2 ⋅ atan2(√a, √(1−a))
d = R ⋅ c
```

Where:
- φ = latitude in radians
- λ = longitude in radians
- R = Earth's radius (6371 km)

**Rationale**:
- Industry-standard formula for great-circle distance
- Accounts for Earth's spherical shape
- Accurate for distances up to ~20,000 km
- Better than Pythagorean approximation for geodesic calculations

### State Management

**BLoC with Freezed** was selected over alternatives (Provider, Riverpod, GetX):

**Advantages**:
- Clear separation between UI and business logic
- Predictable state changes via events
- Excellent for complex async flows (Timer, location updates)
- Freezed ensures immutability and reduces boilerplate
- Built-in testing support with `blocTest` package

### In-Memory Storage

Location readings are stored in a simple `List<LocationReading>`:

**Rationale**:
- Assessment scope doesn't require persistence across app restarts
- Keeps codebase simple and focused on core features
- Easy to extend to SQLite or Hive if persistence is needed later
- Sufficient for tracking sessions (typical duration < 1 hour)

### UI Design

Material 3 design system with:
- **Status Indicator**: Green dot for active, gray for inactive
- **Control Panel**: Card-based layout with target info and filter dropdown
- **Reading Cards**: Elevation and borders for clear separation
- **Color Coding**: Green for start, red for stop (universal conventions)

## Assumptions

1. **Foreground Tracking Only**: Location updates only occur when app is in foreground
2. **Network Not Required**: No actual API calls; target coordinates are static
3. **Single Target**: One target location at a time (loaded from JSON)
4. **Session-Based**: Readings cleared when app is fully closed
5. **Accuracy**: High accuracy location settings (best for outdoor use)
6. **Update Interval**: Fixed 5-second interval (not configurable)
7. **Coordinate System**: WGS84 (GPS standard)
8. **Target Location**: Pre-configured to Singapore coordinates (1.265°N, 103.695°E)

## Permissions

### Android

Required permissions in `AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

### iOS

Required key in `Info.plist`:
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs access to your location to track distance from target</string>
```

## Known Limitations

1. **No Background Tracking**: Location updates stop when app is backgrounded
2. **No Persistence**: All readings lost on app termination
3. **Single Session**: Cannot save/load multiple tracking sessions
4. **Fixed Target**: Target coordinates are hardcoded in JSON (not user-configurable)
5. **Emulator Testing**: GPS simulation required on emulators (iOS Simulator: Features → Location)

## Testing

### Unit Tests

Run unit tests:
```bash
flutter test test/widget_test.dart
```

**Current Test Coverage**:
- ✅ App initialization and loading
- ✅ Initial empty state rendering
- ✅ UI component presence verification

### Manual Testing Checklist

- [ ] Grant location permission on first launch
- [ ] Start tracking button changes to "Stop Tracking"
- [ ] Readings appear every 5 seconds
- [ ] Timestamp, coordinates, and distance display correctly
- [ ] Filter dropdown updates displayed readings
- [ ] Stop tracking halts new readings
- [ ] Control panel shows target coordinates
- [ ] Status indicator changes color (gray → green)
- [ ] Error handling for permission denial

## Future Enhancements

- 🔄 Background location tracking with WorkManager
- 💾 Persistent storage (SQLite/Hive)
- 🗺️ Map view with markers for target and current location
- 📊 Distance/time charts and statistics
- 📍 Multiple target locations
- ⚙️ Configurable update intervals
- 🌐 Real backend API integration
- 🧪 Comprehensive unit and integration tests
- ♿ Accessibility improvements (screen reader support)
- 🌍 Internationalization (i18n) support

## License

This project is developed as a technical assessment for Detrack.

## Contact

For questions or issues, please contact [Your Name] at [Your Email].

---

**Built with ❤️ using Flutter**