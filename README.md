# 🌿 Eco Route Planner - Android App

Aplikasi mobile untuk menemukan rute perjalanan dengan emisi karbon terendah menggunakan walking, cycling, dan public transport.

![Flutter](https://img.shields.io/badge/Flutter-3.35.6-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.9.2-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-MIT-green)

---

## ✨ Fitur Utama

### 🔐 Autentikasi
- ✅ Splash screen dengan branding
- ✅ Onboarding (3 slides)
- ✅ Register dengan validasi lengkap
- ✅ Login dengan mock credentials
- ✅ Profile management

### 🗺️ Perencanaan Rute
- ✅ **Map full-screen** dengan OpenStreetMap
- ✅ **Bottom sheet yang bisa di-hide/show**
- ✅ Input origin dan destination
- ✅ Selector mode transportasi (4 pilihan)
- ✅ **Tombol Current Location (FAB)**
- ✅ Animasi smooth untuk UI interactions

### 🚴 Perhitungan Eco Route
- ✅ 3 opsi rute: Fastest, Shortest, Eco
- ✅ Kalkulasi emisi CO₂:
  - Walking: 0 g CO₂
  - Cycling: 0 g CO₂  
  - Public Transport: 60 g/km
- ✅ Visualisasi polyline dengan gradient
- ✅ Marker start dan end dengan style modern

### 📊 Hasil Rute
- ✅ Map preview dengan polyline gradient (green → orange)
- ✅ Cards untuk setiap route option
- ✅ Detail: distance, duration, emissions
- ✅ Badge "Zero Emissions" untuk route eco
- ✅ Comparison savings text

### 👤 Profile
- ✅ Tampilan info user
- ✅ Ubah preferred transport mode
- ✅ About dialog
- ✅ Logout

---

## 🎨 Design Highlights

### Modern UI/UX
- **Transparent status bar** (edge-to-edge mode)
- **Floating action buttons** dengan white background + shadow
- **Bottom sheet** dengan rounded corners (32px)
- **Gradient polyline** untuk visualisasi route
- **Elevated cards** dengan shadow effects
- **Smooth animations** (SlideTransition, curves)

### Color Scheme
- **Primary**: #10B981 (Green - eco friendly)
- **Accent**: Orange.shade400 (destination marker)
- **Background**: White dengan subtle gray untuk surfaces
- **Text**: Slate scale (900, 600, 500, 400)

### Typography
- **Font**: Inter (Google Fonts)
- **Weights**: Regular (400), Medium (500), SemiBold (600), Bold (700)
- **Sizes**: 12px - 32px dengan proper line heights

---

## 📱 Screenshots

### Home Screen
```
┌─────────────────────────────┐
│  [≡]                  [👤]  │  ← Floating buttons
│                             │
│         FULL MAP            │
│     dengan Marker           │
│        Lokasi Anda          │
│                             │
│                    [📍]     │  ← FAB Location
│╔═══════════════════════════╗│
│║ 🏠 Plan Your Route        ║│
│║                           ║│
│║ [•] From: Your Location   ║│
│║ [•] To: Choose Dest       ║│
│║                           ║│
│║ [🚶][🚴][🚌][🌿]         ║│
│║                           ║│
│║ [Find Eco Route] 🟢       ║│
│╚═══════════════════════════╝│
└─────────────────────────────┘
```

### Route Results
```
┌─────────────────────────────┐
│  [←] Route Options          │
│                             │
│    MAP dengan Polyline      │
│    Gradient (Green→Orange)  │
│     A ────────────→ B       │
│                             │
│╔═══════════════════════════╗│
│║ 🔵 Fastest Route          ║│
│║ 🚴 Cycling • 3.5 km       ║│
│║ ⏱ 18 min • 0 g CO₂       ║│
│╠═══════════════════════════╣│
│║ 🟢 Eco Route ✓            ║│
│║ 🚶 Walking • 3.2 km       ║│
│║ ⏱ 45 min • 0 g CO₂       ║│
│╚═══════════════════════════╝│
└─────────────────────────────┘
```

---

## 🚀 Instalasi & Setup

### Prerequisites
```bash
- Flutter SDK 3.10+
- Android Studio atau VS Code
- Android device/emulator (Android 5.0+)
- Git
```

### Clone & Run
```bash
# Clone repository
git clone <repo-url>
cd eco_route_planner

# Install dependencies
flutter pub get

# Run in debug mode
flutter run

# Build release APK
flutter build apk --release
```

### Mock Login Credentials
```
Email: test@eco.com
Password: test123
```

---

## 📂 Struktur Project

```
eco_route_planner/
├── android/              # Android native code
├── lib/
│   ├── config/
│   │   ├── theme.dart           # Material 3 theme
│   │   └── routes.dart          # Named routes
│   ├── models/
│   │   ├── user.dart            # User model
│   │   ├── route_option.dart   # Route data model
│   │   └── transport_mode.dart # Transport enum
│   ├── providers/
│   │   ├── auth_provider.dart  # Auth state
│   │   ├── route_provider.dart # Route state
│   │   └── user_provider.dart  # User preferences
│   ├── services/
│   │   ├── mock_auth_service.dart
│   │   └── mock_route_service.dart
│   ├── screens/
│   │   ├── splash_screen.dart
│   │   ├── onboarding_screen.dart
│   │   ├── auth/
│   │   │   ├── login_screen.dart
│   │   │   └── register_screen.dart
│   │   ├── home/
│   │   │   └── home_screen_v2.dart    # ✨ NEW
│   │   ├── routes/
│   │   │   ├── route_results_screen_v2.dart  # ✨ NEW
│   │   │   └── route_detail_screen.dart
│   │   └── profile/
│   │       └── profile_screen.dart
│   ├── widgets/
│   │   ├── eco_button.dart
│   │   ├── custom_text_field.dart
│   │   ├── transport_mode_selector.dart
│   │   ├── route_card.dart
│   │   └── emission_indicator.dart
│   └── main.dart            # Entry point + system bar setup
├── assets/
│   ├── images/
│   └── icons/
├── pubspec.yaml
└── README.md
```

---

## 🎯 Cara Menggunakan

### 1. Hide/Show Bottom Sheet
- Tap **icon panah bawah** (⬇️) di kanan atas bottom sheet
- Bottom sheet akan slide keluar dari layar
- Muncul FAB "Show Route Options" di tengah bawah
- Tap FAB untuk menampilkan kembali

### 2. Current Location Button
- Tap **FAB dengan icon location** (📍) di kanan bawah
- Map otomatis zoom ke posisi Anda
- Marker hijau menunjukkan lokasi current
- Snackbar konfirmasi muncul

### 3. Find Eco Route
1. Masukkan **From** (atau use current location)
2. Masukkan **To** (destination)
3. Pilih **transport mode** (tap icon)
4. Tap **"Find Eco Route"** (button hijau)
5. Tunggu loading (2 detik simulasi)
6. Lihat hasil 3 route options
7. Tap card untuk detail

### 4. View Route Details
- Tap salah satu route card
- Lihat map full dengan polyline
- Lihat detail emisi CO₂
- Badge "Eco-Friendly!" jika 0 emisi
- Tap "Start Navigation" (placeholder)

---

## 🔧 Teknologi & Packages

### Dependencies
```yaml
dependencies:
  flutter: sdk
  provider: ^6.1.1          # State management
  flutter_map: ^6.1.0       # OpenStreetMap
  latlong2: ^0.9.0          # Lat/lng utilities
  geolocator: ^10.1.0       # GPS location
  shared_preferences: ^2.2.2 # Local storage
  google_fonts: ^6.1.0      # Inter font
  flutter_svg: ^2.0.9       # SVG support
```

### State Management
```dart
// Provider pattern
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => AuthProvider()),
    ChangeNotifierProvider(create: (_) => RouteProvider()),
    ChangeNotifierProvider(create: (_) => UserProvider()),
  ],
  child: MaterialApp(...),
)
```

### Animation
```dart
// Bottom sheet slide animation
AnimationController + SlideTransition
Duration: 300ms
Curve: easeInOut
Offset: (0, 1) untuk slide down
```

---

## 📈 Roadmap (Future Updates)

### v2.0 - Backend Integration
- [ ] Real authentication API (Firebase/Node.js)
- [ ] JWT token management
- [ ] Password reset via email

### v2.1 - Real Route Calculation
- [ ] GraphHopper API integration
- [ ] OpenRouteService API alternative
- [ ] Actual polyline dari API
- [ ] Real-time traffic data

### v2.2 - Route History
- [ ] Database untuk history (SQLite/Firestore)
- [ ] History list screen
- [ ] View/delete saved routes
- [ ] Export to CSV

### v3.0 - Advanced Features
- [ ] Real GPS tracking
- [ ] Turn-by-turn navigation
- [ ] Push notifications
- [ ] Social sharing
- [ ] Gamification (badges, leaderboard)
- [ ] Profile photo upload
- [ ] Multi-language (EN, ID)
- [ ] Offline mode dengan cache

---

## 🐛 Known Issues

1. **Android SDK Path with Spaces**
   - Warning dari Flutter Doctor
   - Tidak mempengaruhi build APK
   - Solusi: Pindahkan SDK ke path tanpa spasi

2. **First Build Takes Long**
   - Gradle download dependencies
   - Normal untuk first-time build
   - Subsequent builds lebih cepat

3. **Mock Data Only**
   - Semua route calculations adalah mock
   - Tidak ada real API calls
   - Data tidak persist setelah app restart

---

## 📝 Credits & License

### Developer
Built with ❤️ using Flutter

### Packages Used
- flutter_map (OpenStreetMap)
- Provider (State Management)
- Google Fonts (Typography)
- And more... (see pubspec.yaml)

### License
MIT License - Feel free to use for learning & development

---

## 📞 Support

Untuk pertanyaan atau issue:
1. Baca dokumentasi lengkap di `/FITUR_BARU.md`
2. Check project plan di `/plans/`
3. Review code di `/lib/`

---

**Happy Coding! 🚀🌿**

*"Travel Green, Live Clean"*
