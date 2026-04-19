import 'package:flutter/material.dart';
import 'package:parkease_app/core/constants/app_constants.dart';
import 'package:parkease_app/presentation/screens/auth/login_screen.dart';
import 'package:parkease_app/presentation/screens/auth/otp_screen.dart';
import 'package:parkease_app/presentation/screens/auth/signup_screen.dart';
import 'package:parkease_app/presentation/screens/auth/splash_screen.dart';
import 'package:parkease_app/presentation/screens/auth/verified_screen.dart';
import 'package:parkease_app/presentation/screens/booking/booking_confirm_screen.dart';
import 'package:parkease_app/presentation/screens/booking/my_bookings_screen_v2.dart';
import 'package:parkease_app/presentation/screens/host/screens/add_listing_screen.dart';
import 'package:parkease_app/presentation/screens/host/screens/host_home_screen.dart';
import 'package:parkease_app/presentation/screens/host/widgets/host_shell.dart';
import 'package:parkease_app/presentation/screens/messages/messages_screen_v2.dart';
import 'package:parkease_app/presentation/screens/parking/search_screen.dart';
import 'package:parkease_app/presentation/screens/parking/spot_detail_screen.dart';
import 'package:parkease_app/presentation/screens/profile/profile_screen_v2.dart';
import 'package:parkease_app/presentation/screens/role_section/role_section_screen.dart';
import 'package:parkease_app/shell/main_shell.dart';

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
        return MaterialPageRoute(
          builder: (_) => const MainShell(initialIndex: 0),
        );

      // Deep-link shortcuts into specific tabs (optional but handy)
      case AppConstants.routeMyBookings:
        return MaterialPageRoute(
          builder: (_) => const MainShell(initialIndex: 1),
        );

      case AppConstants.routeMessages:
        return MaterialPageRoute(
          builder: (_) => const MainShell(initialIndex: 2),
        );

      case AppConstants.routeProfile:
        return MaterialPageRoute(
          builder: (_) => const MainShell(initialIndex: 3),
        );

      // ── Sub-screens (push on top of MainShell) ──────────
      case AppConstants.routeSpotDetail:
        return MaterialPageRoute(builder: (_) => const SpotDetailScreenV2());

      case AppConstants.routeBookingConfirm:
        return MaterialPageRoute(
          builder: (_) => const BookingConfirmScreenV2(),
        );

      case AppConstants.routeSearch:
        return MaterialPageRoute(builder: (_) => const SearchScreenV2());
      case AppConstants.routeSpotDetail:
        return MaterialPageRoute(builder: (_) => const SpotDetailScreenV2());
      case AppConstants.routeBookingConfirm:
        return MaterialPageRoute(
          builder: (_) => const BookingConfirmScreenV2(),
        );

      // host flow

      case AppConstants.routeAddListing:
        return MaterialPageRoute(builder: (_) => const AddListingScreen());

      case AppConstants.routeHostHome:
        return MaterialPageRoute(
          builder: (_) => const HostShell(initialIndex: 0),
        );

      case AppConstants.routeHostBookings:
        return MaterialPageRoute(
          builder: (_) => const HostShell(initialIndex: 1),
        );

      case AppConstants.routeHostSpots:
        return MaterialPageRoute(
          builder: (_) => const HostShell(initialIndex: 2),
        );

      case AppConstants.routeHostProfile:
        return MaterialPageRoute(
          builder: (_) => const HostShell(initialIndex: 3),
        );

      case AppConstants.routeMessages:
        return MaterialPageRoute(builder: (_) => const MessagesScreenV2());
      case AppConstants.routeProfile:
        return MaterialPageRoute(builder: (_) => const ProfileScreenV2());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
