# Spec Provenance

**Date**: 2025-11-18  
**Mode**: Plan Mode  
**User Request**: Build a complete Flutter Android UI prototype for "Eco Route Planner" - an app that finds travel routes with the lowest carbon emissions for walking, cycling, and public transport.

**Scope Decision**: UI prototype with mock data and navigation - demonstrating the full user experience without backend integration yet. This allows rapid testing and validation of the core concept before building infrastructure.

---

# Spec Header

## Name
**Eco Route Planner** - Flutter Android UI Prototype

## Smallest Acceptable Scope (MVP)
A fully navigable Flutter Android UI prototype that demonstrates:
- User authentication flow (register, login) with mock validation
- Map-based home screen with origin/destination inputs
- Transport mode selection (Walking, Cycling, Public Transport, Auto Eco)
- Eco route results displaying 3 options (Fastest, Shortest, Lowest Carbon) with mock calculations
- Route detail view showing emissions data
- Basic user profile screen
- Modern eco-themed design (green, clean, professional)

**What's OUT of scope for v1**:
- Real backend API integration
- Actual route calculation via GraphHopper/OpenRouteService
- Database persistence
- Route history system (saved for v2)
- Password reset functionality
- Real GPS location (can use mock coordinates)
- Profile photo upload

## Non-Goals
- iOS build (Android-only for now)
- Production backend deployment
- App store publication
- Multi-language support
- Offline mode

---

# Paths to Supplementary Guidelines

**Design System**:
- https://raw.githubusercontent.com/memextech/templates/refs/heads/main/design/minimalist-b2b-professional.md
  - Clean, trustworthy design optimized for clarity
  - Color system adapted to eco-theme with green accents
  - Inter font family throughout
  - Professional component styling

**Tech Stack Reference**:
- Not using fullstack_app.md (that's for web with Next.js/Turso)
- Flutter-specific implementation with Provider for state management

---

# Decision Snapshot

| Decision | Choice | Rationale |
|----------|--------|-----------|
| **Platform** | Flutter (Android-first) | User specified Flutter/Android; cross-platform capability preserved for future iOS |
| **Scope** | UI Prototype with mock data | Ship faster, validate UX before backend investment |
| **State Management** | Provider | Simple, official Flutter solution; easy to understand |
| **Map Library** | flutter_map + OpenStreetMap | Free, no API keys needed for prototype; production-ready |
| **Design Theme** | Eco-minimalist (green accents) | Professional + trustworthy from minimalist-b2b-professional.md, adapted with green for eco focus |
| **Mock Data Strategy** | Hardcoded route calculations | Demonstrates carbon emission logic without external APIs |
| **Authentication** | Local mock (no backend) | Form validation only; stores mock user in memory |

---

# Architecture at a Glance

```
eco_route_planner/
├── lib/
│   ├── main.dart                          # App entry point
│   ├── config/
│   │   ├── theme.dart                     # Eco-themed Material 3 design system
│   │   └── routes.dart                    # Named route definitions
│   ├── models/
│   │   ├── user.dart                      # User data model
│   │   ├── route_option.dart             # Route with emissions data
│   │   └── transport_mode.dart            # Enum for transport types
│   ├── providers/
│   │   ├── auth_provider.dart            # Mock authentication state
│   │   ├── route_provider.dart           # Route calculation + state
│   │   └── user_provider.dart            # User profile state
│   ├── services/
│   │   ├── mock_auth_service.dart        # Simulates login/register
│   │   └── mock_route_service.dart       # Calculates eco routes (mock)
│   ├── screens/
│   │   ├── splash_screen.dart
│   │   ├── onboarding_screen.dart
│   │   ├── auth/
│   │   │   ├── register_screen.dart
│   │   │   └── login_screen.dart
│   │   ├── home/
│   │   │   └── home_screen.dart          # Map + route inputs
│   │   ├── routes/
│   │   │   ├── route_results_screen.dart # 3 route options
│   │   │   └── route_detail_screen.dart  # Detailed emissions
│   │   └── profile/
│   │       └── profile_screen.dart
│   └── widgets/
│       ├── eco_button.dart                # Styled primary button
│       ├── transport_mode_selector.dart   # Icon buttons for modes
│       ├── route_card.dart                # Card showing route option
│       ├── emission_indicator.dart        # Visual CO2 display
│       └── custom_text_field.dart         # Styled input fields
├── assets/
│   ├── images/
│   │   └── logo.png
│   └── icons/
│       ├── walk.png
│       ├── bike.png
│       ├── bus.png
│       └── leaf.png
├── pubspec.yaml
└── README.md
```

---

# Implementation Plan

## Phase 1: Project Setup & Configuration

### 1.1 Create Flutter Project
```bash
flutter create eco_route_planner
cd eco_route_planner
```

### 1.2 Update pubspec.yaml
Add dependencies:
```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1              # State management
  flutter_map: ^6.1.0           # OpenStreetMap integration
  latlong2: ^0.9.0              # Lat/lng utilities
  geolocator: ^10.1.0           # GPS (mock for now)
  shared_preferences: ^2.2.2    # Local storage for mock auth
  google_fonts: ^6.1.0          # Inter font
  flutter_svg: ^2.0.9           # Icon support
```

### 1.3 Setup Theme (config/theme.dart)
Implement eco-minimalist design system:
- **Primary color**: #10b981 (green-500, eco accent)
- **Secondary color**: #2563eb (blue-600, professional accent)
- **Background**: #ffffff (clean white)
- **Surface**: #f8fafc (slate-50)
- **Text colors**: slate scale from minimalist-b2b-professional.md
- **Typography**: Google Fonts Inter (regular 400, medium 500, semibold 600, bold 700)
- **Components**: 12px border radius, elevation shadows, green accent for primary actions

### 1.4 Configure Routes (config/routes.dart)
Named routes:
- `/` → SplashScreen
- `/onboarding` → OnboardingScreen
- `/login` → LoginScreen
- `/register` → RegisterScreen
- `/home` → HomeScreen
- `/route-results` → RouteResultsScreen
- `/route-detail` → RouteDetailScreen
- `/profile` → ProfileScreen

---

## Phase 2: Data Models

### 2.1 TransportMode enum (models/transport_mode.dart)
```dart
enum TransportMode {
  walking,
  cycling,
  publicTransport,
  autoEco  // Automatically choose lowest carbon
}
```
Include helper methods for display names and icons.

### 2.2 User model (models/user.dart)
```dart
class User {
  String id;
  String fullName;
  String username;
  String email;
  String city;
  TransportMode preferredMode;
}
```

### 2.3 RouteOption model (models/route_option.dart)
```dart
class RouteOption {
  String id;
  String type;              // 'fastest', 'shortest', 'eco'
  TransportMode mode;
  double distanceKm;
  int durationMinutes;
  double emissionGrams;     // CO2 in grams
  List<LatLng> polyline;    // For map display
  String summary;
}
```

---

## Phase 3: Mock Services

### 3.1 MockAuthService (services/mock_auth_service.dart)
Methods:
- `register(fullName, username, email, password, city)` → Mock validation, return mock User
- `login(email, password)` → Check against mock credentials (email: test@eco.com, pass: test123)
- `logout()` → Clear mock session
- Validation rules:
  - Email format check
  - Password min 6 characters
  - Required fields check

### 3.2 MockRouteService (services/mock_route_service.dart)
Core carbon emission calculation logic:
```dart
double calculateEmissions(TransportMode mode, double distanceKm) {
  switch (mode) {
    case TransportMode.walking:
      return 0.0;
    case TransportMode.cycling:
      return 0.0;
    case TransportMode.publicTransport:
      // Assume average: 60g/km (mix of bus 80g, train 40g)
      return distanceKm * 60.0;
    default:
      return 0.0;
  }
}
```

Method: `getEcoRoutes(origin, destination, selectedMode)`
- Generate 3 mock routes:
  1. **Fastest**: Shortest duration, moderate distance
  2. **Shortest**: Minimum distance, moderate duration
  3. **Eco (lowest carbon)**: Walking/cycling prioritized, minimal emissions
- Return list of RouteOption with mock polylines
- If mode is `autoEco`, automatically select walking or cycling

---

## Phase 4: State Management (Providers)

### 4.1 AuthProvider (providers/auth_provider.dart)
State:
- `User? currentUser`
- `bool isAuthenticated`
- `bool isLoading`
- `String? errorMessage`

Methods:
- `login(email, password)`
- `register(...)`
- `logout()`
- Use MockAuthService internally

### 4.2 RouteProvider (providers/route_provider.dart)
State:
- `String origin`
- `String destination`
- `TransportMode selectedMode`
- `List<RouteOption> routeOptions`
- `RouteOption? selectedRoute`
- `bool isCalculating`

Methods:
- `setOrigin(value)`
- `setDestination(value)`
- `setTransportMode(mode)`
- `calculateRoutes()` → Calls MockRouteService
- `selectRoute(route)`

### 4.3 UserProvider (providers/user_provider.dart)
State:
- `TransportMode preferredMode`
- Methods for updating profile data

---

## Phase 5: UI Screens

### 5.1 SplashScreen (screens/splash_screen.dart)
- Full-screen gradient (light green to white)
- Centered app logo/icon (leaf icon)
- App name "Eco Route Planner" in Inter Bold 32px
- 2-second delay, then navigate to `/onboarding` or `/home` (check auth)

### 5.2 OnboardingScreen (screens/onboarding_screen.dart)
- 3 slides with PageView:
  1. "Plan Eco-Friendly Routes" - illustration/icon
  2. "Reduce Your Carbon Footprint" - CO2 stats visual
  3. "Choose Green Transport" - transport mode icons
- Green dot indicators for current page
- "Get Started" button on last slide → navigate to `/register`
- "Skip" text button → navigate to `/login`

### 5.3 RegisterScreen (screens/auth/register_screen.dart)
Layout:
- Header: "Create Account" (Inter SemiBold 28px)
- Form fields (custom_text_field widget):
  - Full Name
  - Username
  - Email
  - Password (obscured)
  - City
- Dropdown: Preferred Transport Mode
- Primary button: "Sign Up" (green, full width)
- Error text display (red, 14px)
- Footer: "Already have an account? Login" (navigate to `/login`)

Validation:
- All fields required
- Email format check
- Password min 6 chars
- Show inline errors

### 5.4 LoginScreen (screens/auth/login_screen.dart)
Layout:
- Header: "Welcome Back" (Inter SemiBold 28px)
- Subheader: "Plan your eco-friendly journey"
- Email field
- Password field
- "Forgot Password?" text (disabled for prototype)
- "Login" primary button
- Footer: "Don't have an account? Sign Up"

Functionality:
- Call AuthProvider.login()
- On success → navigate to `/home`
- Show loading spinner during auth
- Display error message if failed

### 5.5 HomeScreen (screens/home/home_screen.dart)
**Layout Structure**:
- **AppBar**: 
  - Title: "Eco Route Planner"
  - Actions: Profile icon button → `/profile`
- **Body (Stack)**:
  - **Bottom Layer**: FlutterMap widget
    - OpenStreetMap tiles
    - Center on mock location (lat: 51.5074, lng: -0.1278, London)
    - Zoom level: 13
    - Show markers for origin/destination when set
  - **Top Layer (Overlay Card)**: 
    - White card with shadow at bottom of screen
    - Origin input field (with location icon)
    - Destination input field (with pin icon)
    - TransportModeSelector widget (4 circular icon buttons)
    - "Find Eco Route" primary button (full width, green)

**Behavior**:
- TransportModeSelector highlights selected mode
- When "Find Eco Route" pressed:
  - Validate origin/destination not empty
  - Show loading overlay
  - Call RouteProvider.calculateRoutes()
  - Navigate to `/route-results`

### 5.6 RouteResultsScreen (screens/routes/route_results_screen.dart)
**Layout**:
- **AppBar**: "Route Options" with back button
- **Body**: 
  - Map preview (1/3 of screen) showing selected route polyline
  - Route options list (2/3 of screen):
    - 3 RouteCard widgets (fastest, shortest, eco)
    - Each card shows:
      - Route type badge (colored tag)
      - Transport mode icon
      - Distance (e.g., "3.2 km")
      - Duration (e.g., "25 min")
      - Emissions (e.g., "0 g CO₂" in green)
      - Polyline preview thumbnail
    - Card highlight: Eco route has green border
  - Tap card → select route, navigate to `/route-detail`

### 5.7 RouteDetailScreen (screens/routes/route_detail_screen.dart)
**Layout**:
- **AppBar**: "Route Details" with back button
- **Body (ScrollView)**:
  - Full-screen map (400px height) with route polyline
  - **Details Card**:
    - Transport mode icon + name
    - Route type (e.g., "Lowest Carbon Route")
    - Distance row (icon + "3.2 km")
    - Duration row (icon + "25 min")
    - **Emissions Section**:
      - Large CO2 value (e.g., "0 g CO₂")
      - Green checkmark icon + "Eco-Friendly!"
      - Comparison text: "80g less than bus"
    - **Savings Visual** (if emissions > 0):
      - Progress bar showing emission level
      - Tree icon + "Equivalent to X trees planted"
  - "Start Navigation" button (placeholder, shows toast)

### 5.8 ProfileScreen (screens/profile/profile_screen.dart)
**Layout**:
- **AppBar**: "Profile"
- **Body (ScrollView)**:
  - **Header Card**:
    - Circular avatar (placeholder icon, green background)
    - User's full name (Inter SemiBold 24px)
    - Email (secondary text)
    - City (secondary text)
  - **Settings Section**:
    - List tile: "Preferred Transport Mode"
      - Shows current mode
      - Tap → show bottom sheet to change
    - List tile: "Edit Profile" (placeholder)
    - List tile: "About" (placeholder)
  - **Logout Button** (red text, bottom)
    - Calls AuthProvider.logout()
    - Navigate to `/login`

---

## Phase 6: Custom Widgets

### 6.1 EcoButton (widgets/eco_button.dart)
Reusable primary button:
- Green background (#10b981)
- White text (Inter SemiBold 16px)
- 56px height (good touch target)
- 12px border radius
- Loading state (shows spinner, disables tap)
- Shadow elevation

### 6.2 TransportModeSelector (widgets/transport_mode_selector.dart)
Row of 4 circular icon buttons:
- Walking (walk icon)
- Cycling (bike icon)
- Public Transport (bus icon)
- Auto Eco (leaf icon)
- Selected state: green fill, white icon
- Unselected: white fill, gray icon, border
- 64px diameter each
- 12px spacing between

### 6.3 RouteCard (widgets/route_card.dart)
Card displaying route option:
- White background, shadow, 12px radius
- 16px padding
- Route type badge (top-right corner)
- Transport mode icon (left)
- Distance, duration, emissions rows
- Tap ripple effect
- Optional green border (for eco route)

### 6.4 EmissionIndicator (widgets/emission_indicator.dart)
Visual CO2 display:
- Large emission value (Inter Bold 32px)
- Color-coded:
  - 0g = green (#10b981)
  - 1-50g = yellow (#f59e0b)
  - 51-100g = orange (#f97316)
  - 100g+ = red (#ef4444)
- Icon (leaf for 0g, cloud for others)
- Subtitle: "Carbon Emissions"

### 6.5 CustomTextField (widgets/custom_text_field.dart)
Styled text input:
- Light gray background (#f1f5f9)
- Border on focus (green)
- 16px padding
- Inter Regular 16px
- Error state (red border, error text below)
- Optional prefix icon (location, email, etc.)

---

## Phase 7: App Integration

### 7.1 main.dart Setup
```dart
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => RouteProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: EcoRouteApp(),
    ),
  );
}
```

### 7.2 Material App Configuration
- Theme: ecoTheme from config/theme.dart
- Initial route: `/`
- Routes: from config/routes.dart
- Debug banner: false

### 7.3 Auth Guard Logic
In main navigation:
- Check `AuthProvider.isAuthenticated`
- If false → show LoginScreen
- If true → show HomeScreen
- Implement in splash screen navigation

---

# Verification & Demo Script

## Build & Run Checklist

### Prerequisites
- Flutter SDK 3.10+ installed
- Android Studio / VS Code with Flutter plugin
- Android emulator or physical device

### Build Commands
```bash
# Get dependencies
flutter pub get

# Run on Android device/emulator
flutter run

# Build APK
flutter build apk --release
```

### Expected Outputs
- Debug APK: `build/app/outputs/flutter-apk/app-debug.apk`
- Release APK: `build/app/outputs/flutter-apk/app-release.apk`

---

## Demo Flow (Manual Test Script)

### 1. First Launch
- [ ] Splash screen appears for 2 seconds
- [ ] Onboarding slides show (swipeable)
- [ ] Can skip to login or complete to register

### 2. User Registration
- [ ] Tap "Get Started" on onboarding
- [ ] Fill registration form:
  - Full Name: "John Doe"
  - Username: "johndoe"
  - Email: "john@example.com"
  - Password: "test123"
  - City: "London"
  - Preferred Mode: "Cycling"
- [ ] Tap "Sign Up"
- [ ] Validate form errors if fields empty
- [ ] Success → navigate to Home

### 3. Login Flow (after logout)
- [ ] Use credentials: test@eco.com / test123
- [ ] Invalid credentials show error
- [ ] Valid login → navigate to Home

### 4. Home Screen - Route Planning
- [ ] Map displays centered on London
- [ ] Enter origin: "Hyde Park"
- [ ] Enter destination: "Tower Bridge"
- [ ] Select transport mode: "Cycling"
- [ ] Tap "Find Eco Route"
- [ ] Loading indicator shows
- [ ] Navigate to Route Results

### 5. Route Results Screen
- [ ] Map shows mock polyline
- [ ] 3 route cards display:
  - Fastest Route (cycling, ~25 min, 0g CO₂)
  - Shortest Route (cycling, 3.2 km, 0g CO₂)
  - Eco Route (walking, 0g CO₂, highlighted green)
- [ ] Tap on Eco Route card

### 6. Route Detail Screen
- [ ] Full map with route polyline
- [ ] Details show:
  - Walking mode
  - Distance: 3.2 km
  - Duration: 45 min
  - Emissions: 0 g CO₂
  - "Eco-Friendly!" badge
- [ ] "Start Navigation" button shows toast (placeholder)

### 7. Profile Screen
- [ ] Tap profile icon in home AppBar
- [ ] User info displays correctly
- [ ] Change preferred transport mode:
  - Tap "Preferred Transport Mode"
  - Bottom sheet with options appears
  - Select "Public Transport"
  - Sheet closes, preference updates
- [ ] Tap "Logout"
- [ ] Navigate to Login screen

---

## Visual Verification

### Design System Check
- [ ] Green primary color (#10b981) used for accents
- [ ] Inter font throughout
- [ ] 12px border radius on cards/buttons
- [ ] Clean white backgrounds
- [ ] Proper spacing (16px, 24px padding)
- [ ] Shadow elevations on cards
- [ ] Green highlights on eco options

### Responsive Layout
- [ ] All screens render correctly on 360x640 (small phone)
- [ ] All screens render correctly on 411x823 (Pixel 4)
- [ ] Touch targets minimum 48x48
- [ ] No text cutoff or overflow

### Icons & Assets
- [ ] Transport mode icons display
- [ ] Leaf icon for eco/logo
- [ ] Map tiles load from OpenStreetMap
- [ ] Loading spinners work

---

## Mock Data Validation

### Route Calculations
Verify emission logic in RouteDetailScreen:
- [ ] Walking: 0g CO₂
- [ ] Cycling: 0g CO₂
- [ ] Public Transport: 60g/km (e.g., 3.2km = ~192g)
- [ ] Comparison text accurate

### Auto Eco Mode
- [ ] When "Auto Eco" selected on home, results prioritize walking/cycling
- [ ] Shows lowest emission route first

---

## Performance Check
- [ ] App launches within 3 seconds
- [ ] Smooth scrolling (60fps)
- [ ] Map panning is responsive
- [ ] Form inputs have no lag
- [ ] Screen transitions smooth

---

# Deploy

## Android APK Distribution

### Development Build
```bash
flutter build apk --debug
```
Output: `build/app/outputs/flutter-apk/app-debug.apk`

### Release Build (for testing)
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

**Note**: For prototype, debug APK is sufficient. Release build requires signing keys for production.

### Installation
```bash
# Via ADB
adb install build/app/outputs/flutter-apk/app-debug.apk

# Or transfer APK to device and install manually
```

### Distribution Options for Prototype
1. **Direct APK sharing**: Send APK via email/cloud storage
2. **Firebase App Distribution**: Free, easy beta testing
3. **Internal testing**: Install on physical devices via USB

---

## Next Steps for V2 (Future Backend Integration)

When ready to add real functionality:

### Backend Architecture
- **Option A (Recommended)**: Firebase
  - Firebase Auth (email/password)
  - Firestore for user profiles
  - Cloud Functions for route API proxy
  - Pros: Fast setup, managed infrastructure
  
- **Option B**: Node.js + Express
  - Hosted on Railway/Render/Fly.io
  - PostgreSQL or SQLite database
  - REST API for routes and auth
  - Integrate GraphHopper or OpenRouteService API

### Route History Feature
- Add Firestore/SQL table for route_history
- Create history list screen
- Save routes after calculation
- Add delete/view details functionality

### Real Route Calculation
- Sign up for GraphHopper API (free tier: 500 requests/day)
- Replace MockRouteService with real API calls
- Parse actual polylines and route data
- Handle API errors gracefully

### GPS Location
- Implement Geolocator to get current position
- Add "Use My Location" button
- Request location permissions properly

### Advanced Features
- Turn-by-turn navigation view
- Push notifications for route updates
- Social sharing of eco achievements
- Gamification: badges for low-carbon trips

---

## Design Guidelines Reference

This prototype implements the Minimalist B2B Professional design system with eco-themed adaptations:

**From minimalist-b2b-professional.md**:
- Inter font family (regular, medium, semibold, bold)
- Clean white backgrounds (#ffffff)
- Slate text hierarchy (#0f172a primary, #475569 secondary)
- Professional blue accent (#2563eb) for secondary actions
- 12px border radius on components
- Proper spacing scale (8px, 16px, 24px)
- Accessible contrast ratios (WCAG AA)

**Eco Adaptations**:
- Primary accent changed to green (#10b981) for environmental theme
- Green highlights for eco-friendly routes
- Leaf iconography throughout
- Emission indicators color-coded (green = good, red = high)
- Nature-inspired visual language

---

**End of Plan**

This plan delivers a fully functional, navigable Flutter Android UI prototype that demonstrates the complete Eco Route Planner experience. The mock services simulate real backend behavior, allowing you to test UX flows and validate the carbon calculation logic before investing in infrastructure.

Ready to build when you are! 🌿
