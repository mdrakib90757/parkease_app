# ParkEase - Easy Parking, Worry-Free Journey

A complete Flutter application for parking spot management, built with **Provider state management** and a **clean architecture** approach.

## 🎯 Features

### For Parkers (Users)
- 🔍 **Search & Browse** parking spots with real-time map view
- 💰 **Smart Filtering** - nearby, cheapest, EV charging, secure parking
- 📱 **Easy Booking** - instant reservations with QR code
- 📊 **Booking History** - track all your parking sessions
- ⭐ **Ratings & Reviews** - view host ratings and spot details

### For Hosts (Parking Owners)
- 📊 **Dashboard** - earnings, occupancy, and booking analytics
- 📈 **Weekly Analytics** - earnings visualization with FL Chart
- 📝 **List Management** - add/edit parking spots
- 💵 **Flexible Pricing** - hourly, daily, monthly rates
- 📱 **Booking Notifications** - real-time updates

### General
- 🌐 **Bilingual Support** - Bengali & English interface
- 🔐 **Secure Authentication** - OTP verification
- 🎨 **Beautiful UI** - modern design with smooth animations
- 📍 **Location Services** - integrated map features

---

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart          # Constants & routes
│   ├── theme/
│   │   └── app_theme.dart              # Theme & styling
│   └── utils/
│       └── (utility functions)
│
├── data/
│   ├── models/
│   │   └── models.dart                 # Data models
│   └── repositories/
│       └── parking_repository.dart     # Mock data & API layer
│
├── presentation/
│   ├── providers/
│   │   ├── auth_provider.dart          # Auth state management
│   │   ├── parking_provider.dart       # Parking state management
│   │   └── host_provider.dart          # Host dashboard state
│   │
│   ├── routes/
│   │   └── app_routes.dart             # Route definitions
│   │
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── splash_screen.dart
│   │   │   ├── login_screen.dart
│   │   │   ├── signup_screen.dart
│   │   │   ├── otp_screen.dart
│   │   │   └── verified_screen.dart
│   │   │
│   │   ├── parking/
│   │   │   ├── search_screen.dart      # Map & spot browsing
│   │   │   └── spot_detail_screen.dart # Spot details & booking
│   │   │
│   │   ├── booking/
│   │   │   └── booking_confirm_screen.dart # Confirmation with QR
│   │   │
│   │   └── host/
│   │       ├── host_home_screen.dart   # Dashboard with analytics
│   │       └── add_listing_screen.dart # Add parking spots
│   │
│   ├── widgets/
│   │   └── common_widgets.dart         # Reusable widgets
│   │
│   └── (other presentation files)
│
├── main.dart                            # App entry point
└── pubspec.yaml
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0+
- Dart 3.0+
- Android Studio / Xcode

### Installation

```bash
# Clone the project
git clone <repo-url>
cd parkease

# Get dependencies
flutter pub get

# Run the app
flutter run
```

### Building for Release

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

---

## 🏗️ Architecture Overview

### State Management - Provider Pattern
```dart
// Simple usage
final parking = context.read<ParkingProvider>();
final spots = context.watch<ParkingProvider>().spots;
```

### Data Flow
```
UI (Screens) 
  ↓ calls methods on
Providers (State Management)
  ↓ calls methods on
Repositories (API/Mock Data)
  ↓ returns
Models (Data Classes)
```

### Key Providers

**AuthProvider** - User authentication state
- `login()` - User login
- `signUp()` - Registration
- `verifyOtp()` - OTP verification
- `setUserRole()` - Parker vs Host role

**ParkingProvider** - Parking spots & booking
- `loadSpots()` - Fetch parking spots
- `setFilter()` - Apply filters
- `selectSpot()` - Select a spot
- `bookSpot()` - Create booking

**HostProvider** - Host dashboard
- `loadDashboard()` - Load stats & bookings
- `updateListingField()` - Update listing info
- `submitListing()` - Add new parking spot

---

## 🎨 Design Tokens

### Colors
```dart
primary:      #F05A28 (Orange)
darkNavy:     #1A2341
success:      #34C759 (Green)
warning:      #FF9500
error:        #FF3B30
greyText:     #8A8A8E
lightGrey:    #F2F2F7
```

### Typography
- **Display**: Nunito (800 weight)
- **Headings**: Nunito (700 weight)
- **Body**: Nunito (500 weight)
- **Bengali**: Noto Sans Bengali

### Spacing
- Standard: 8px, 12px, 16px, 20px, 24px, 32px
- Border radius: 12px, 14px, 16px, 20px

---

## 📦 Dependencies

| Package | Purpose |
|---------|---------|
| `provider` | State management |
| `google_fonts` | Custom fonts |
| `qr_flutter` | QR code generation |
| `fl_chart` | Charts & analytics |
| `shimmer` | Loading shimmer effects |
| `intl` | Internationalization |
| `shared_preferences` | Local storage |
| `flutter_map` | Map integration |

---

## 🔐 Authentication Flow

```
Splash → Login/Signup → OTP Verification → Role Selection → Home
```

### Signup Flow
1. User enters name, email, phone, password
2. API validates and sends OTP
3. User enters 4-digit OTP
4. Account verified, user can select role
5. Navigates to appropriate home screen

---

## 💾 Data Models

### UserModel
```dart
class UserModel {
  String id;
  String name;
  String email;
  String phone;
  UserRole role; // parker | host
  bool isVerified;
}
```

### ParkingSpot
```dart
class ParkingSpot {
  String id;
  String name, nameBn;
  double pricePerHour;
  double rating;
  bool hasCCTV, hasEV, isCovered;
  List<String> images;
  // ... more fields
}
```

### BookingModel
```dart
class BookingModel {
  String id;
  String spotId;
  DateTime date;
  int durationHours;
  double totalAmount;
  BookingStatus status; // active | pending | completed | cancelled
}
```

---

## 🎯 Navigation

The app uses **named routes** for navigation:

```dart
// Navigation
Navigator.pushNamed(context, AppConstants.routeSearch);

// With parameters
Navigator.pushReplacementNamed(context, AppConstants.routeHome);
```

All routes are defined in `app_routes.dart`

---

## ✨ Widget Highlights

### Common Widgets (reusable)
- `PrimaryButton` - Main action button
- `AppTextField` - Custom text input
- `SpotCard` - Parking spot card
- `StarRating` - Rating display
- `AvailabilityBadge` - Status badge
- `FeatureBadge` - Feature display
- `StatusChip` - Booking status

### Custom Components
- Interactive map with price bubbles
- Animated progress indicators
- QR code display for bookings
- Weekly earnings chart
- Slot selection interface

---

## 🧪 Testing

To run tests:
```bash
flutter test
```

### Areas Tested
- Provider state updates
- Navigation flows
- Input validation
- Data model serialization

---

## 📝 Code Examples

### Using AuthProvider
```dart
final auth = context.watch<AuthProvider>();

// Login
await auth.login(emailOrPhone, password);

// Check auth state
if (auth.isAuthenticated) {
  // User is logged in
}
```

### Using ParkingProvider
```dart
final parking = context.watch<ParkingProvider>();

// Load spots
await parking.loadSpots();

// Filter
parking.setFilter(ParkingFilter.nearby);

// Book spot
final booking = await parking.bookSpot();
```

### Using HostProvider
```dart
final host = context.watch<HostProvider>();

// Update listing field
host.updateListingField(
  name: 'My Parking Spot',
  hourPrice: 50,
);

// Submit
await host.submitListing();
```

---

## 🌍 Localization

The app supports both Bengali and English. Strings are inline-translated:

```dart
Text(
  'পার্কিং খুঁজছি',  // Bengali
  style: GoogleFonts.notoSansBengali(...),
)
Text(
  'Finding parking',  // English
  style: GoogleFonts.nunito(...),
)
```

For full i18n support, integrate `intl` package for ARB files.

---

## 🤝 Contributing

1. Create a feature branch
2. Make your changes
3. Test thoroughly
4. Submit a pull request

---

## 📄 License

This project is licensed under the MIT License.

---

## 💬 Support

For issues and questions, please open an issue on the repository.

---

## 👨‍💻 Author

Built with ❤️ by the ParkEase Team






<img width="738" height="1600" alt="WhatsApp Image 2026-04-21 at 10 11 28 PM (1)" src="https://github.com/user-attachments/assets/e4faedf8-4c1b-4d8f-b6a0-69257518f430" />
<img width="738" height="1600" alt="WhatsApp Image 2026-04-21 at 10 11 27 PM" src="https://github.com/user-attachments/assets/7ac3ebab-33c4-4de0-86e0-26fb6f9bf97b" />
<img width="738" height="1600" alt="WhatsApp Image 2026-04-21 at 10 11 27 PM (3)" src="https://github.com/user-attachments/assets/cfc713ab-8385-4d9b-85c7-d2ef41f035db" />
<img width="738" height="1600" alt="WhatsApp Image 2026-04-21 at 10 11 27 PM (2)" src="https://github.com/user-attachments/assets/31aff2b1-8c5e-47f0-86ff-f4e7f5b1d96c" />
<img width="738" height="1600" alt="WhatsApp Image 2026-04-21 at 10 11 27 PM (1)" src="https://github.com/user-attachments/assets/3b83b398-c429-403d-a4f6-c1db535d8af8" />
<img width="738" height="1600" alt="WhatsApp Image 2026-04-21 at 10 11 26 PM" src="https://github.com/user-attachments/assets/53ca44b5-15a5-4b9c-be3e-0b7881391842" />


---

**Last Updated:** April 2026
**Version:** 1.0.0
