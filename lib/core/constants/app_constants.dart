class AppConstants {
  // App Info
  static const String appName = 'ParkEase';
  static const String appTaglineBn = 'সহজ পার্কিং, নিশ্চিন্ত যাত্রা';
  static const String appTaglineEn = 'Easy Parking, Worry-Free Journey';

  // Colors
  static const String primaryOrange = '#F05A28';
  static const String darkNavy = '#1A2341';

  // Durations
  static const int otpResendSeconds = 59;
  static const int splashDuration = 2;

  // Pricing
  static const String currency = '৳';

  // Routes
  static const String routeSplash = '/';
  static const String routeLogin = '/login';
  static const String routeSignup = '/signup';
  static const String routeOtp = '/otp';
  static const String routeVerified = '/verified';
  static const String routeRoleSelect = '/role-select';
  static const String routeHome = '/home';
  static const String routeSearch = '/search';
  static const String routeSpotDetail = '/spot-detail';
  static const String routeBookingConfirm = '/booking-confirm';
  static const String routeHostHome = '/host-home';
  static const String routeAddListing = '/add-listing';
  //static const String routeProfile = '/profile';

  static const String routeMyBookings = '/my-bookings';
  static const String routeMessages = '/messages';
  static const String routeProfile = '/profile';

  //static const String routeHostHome        = '/host-home';    // → HostShell index 0
  static const String routeHostBookings = '/host-bookings'; // → HostShell index 1
  static const String routeHostSpots = '/host-spots'; // → HostShell index 2
  static const String routeHostProfile = '/host-profile'; // → HostShell index 3
}
