import 'package:flutter/material.dart';
import 'package:parkease_app/core/constants/app_constants.dart';
import 'package:parkease_app/presentation/screens/auth/login_screen.dart';
import 'package:parkease_app/presentation/screens/auth/otp_screen.dart';
import 'package:parkease_app/presentation/screens/auth/signup_screen.dart';
import 'package:parkease_app/presentation/screens/auth/splash_screen.dart';
import 'package:parkease_app/presentation/screens/auth/verified_screen.dart';
import 'package:parkease_app/presentation/screens/booking/booking_confirm_screen.dart';
import 'package:parkease_app/presentation/screens/host/add_listing_screen.dart';
import 'package:parkease_app/presentation/screens/host/host_home_screen.dart';
import 'package:parkease_app/presentation/screens/parking/search_screen.dart';
import 'package:parkease_app/presentation/screens/parking/spot_detail_screen.dart';
import 'package:parkease_app/presentation/screens/role_section/role_section_screen.dart';

class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppConstants.routeSplash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case AppConstants.routeLogin:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case AppConstants.routeSignup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case AppConstants.routeOtp:
        return MaterialPageRoute(builder: (_) => const OtpScreen());
      case AppConstants.routeVerified:
        return MaterialPageRoute(builder: (_) => const VerifiedScreen());
      case AppConstants.routeRoleSelect:
        return MaterialPageRoute(builder: (_) => const RoleSelectScreen());
      case AppConstants.routeSearch:
        return MaterialPageRoute(builder: (_) => const SearchScreen());
      case AppConstants.routeSpotDetail:
        return MaterialPageRoute(builder: (_) => const SpotDetailScreen());
      case AppConstants.routeBookingConfirm:
        return MaterialPageRoute(builder: (_) => const BookingConfirmScreen());
      case AppConstants.routeHostHome:
        return MaterialPageRoute(builder: (_) => const HostHomeScreen());
      case AppConstants.routeAddListing:
        return MaterialPageRoute(builder: (_) => const AddListingScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
