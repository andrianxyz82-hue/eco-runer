# 🚀 Quick Start Guide - Eco Route Planner

## Cara Tercepat Build & Install APK

### Windows (Mudah)
```bash
# Double click file ini:
build.bat
```

### Manual (Terminal)
```bash
# 1. Bersihkan build lama
flutter clean

# 2. Install dependencies
flutter pub get

# 3. Build APK
flutter build apk --release

# 4. APK ada di:
# build/app/outputs/flutter-apk/app-release.apk
```

---

## 📱 Cara Install ke HP Android

### Method 1: USB (via ADB)
```bash
# Connect HP ke PC dengan USB
# Enable USB Debugging di HP

# Install via ADB
adb install build/app/outputs/flutter-apk/app-release.apk
```

### Method 2: Transfer File
1. Copy file `app-release.apk` ke HP (via USB, email, atau cloud)
2. Buka file APK di HP
3. Tap "Install"
4. Allow "Install from Unknown Sources" jika diminta
5. Tunggu instalasi selesai
6. Tap "Open"

---

## 🎮 Testing App

### Login Credentials
```
Email: test@eco.com
Password: test123
```

### Test Flow
1. **Launch** → Splash 2 detik → Onboarding
2. **Onboarding** → Swipe 3 slides → "Get Started"
3. **Register** → Isi form → "Sign Up"
4. **Home** → Map + bottom sheet muncul
5. **Hide Bottom Sheet** → Tap panah bawah (⬇️)
6. **Show Bottom Sheet** → Tap FAB "Show Route Options"
7. **Current Location** → Tap FAB location button (📍)
8. **Input Route**:
   - From: "Hyde Park"
   - To: "Tower Bridge"
   - Mode: Cycling
9. **Find Route** → Loading 2s → Results
10. **View Results** → 3 route cards → Tap eco route
11. **Detail** → Map + emisi info
12. **Profile** → Top-right icon → Logout

---

## ✨ Fitur Baru (v2)

### 1. Transparent Status Bar
- Status bar Android transparan
- App full screen
- Terlihat lebih modern

### 2. Bottom Sheet Hide/Show
- **Hide**: Tap panah bawah di kanan atas
- **Show**: Tap FAB tengah bawah
- Animasi smooth

### 3. Current Location Button
- FAB hijau di kanan bawah
- Tap untuk zoom ke lokasi Anda
- Marker hijau muncul

### 4. Modern UI
- Floating white buttons (menu, profile)
- Gradient polyline (hijau → orange)
- Elevated cards dengan shadow
- Dot indicators (hijau=from, orange=to)

---

## 🐛 Troubleshooting

### Build Gagal
```bash
# Clean dan rebuild
flutter clean
flutter pub get
flutter build apk --release
```

### APK Tidak Bisa Install
- Enable "Unknown Sources" di Settings
- Check space HP (min 100MB)
- Uninstall version lama dulu

### App Crash
- Check Android version (min 5.0 / API 21)
- Check internet connection (untuk map tiles)
- Restart app

### Map Tidak Muncul
- Check internet connection
- OpenStreetMap butuh internet
- Tunggu tiles loading

---

## 📊 App Size

- **Debug APK**: ~45 MB
- **Release APK**: ~20 MB (compressed)
- **Installed**: ~50 MB

---

## 🔄 Update App

Jika ada version baru:
```bash
# Pull latest code
git pull

# Rebuild
flutter clean
flutter pub get
flutter build apk --release

# Install ulang
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

---

## 📝 Catatan Penting

### Mock Data
- Semua route calculations masih mock
- Tidak ada real API integration
- Data tidak saved setelah restart

### Internet Required
- Map tiles (OpenStreetMap)
- Butuh koneksi stabil

### Permissions
- Location (untuk current location)
- Internet (untuk map)
- Storage (untuk cache)

---

## 🎯 Next Steps

Setelah testing:
1. Report bugs/issues
2. Suggest improvements
3. Request new features
4. Share feedback

---

## 📞 Quick Links

- **Full Documentation**: README.md
- **New Features**: FITUR_BARU.md
- **Project Plan**: plans/2025-11-18.../plan.md

---

**Ready to test! 🚀**

*Build with Flutter • Designed for Earth 🌿*
