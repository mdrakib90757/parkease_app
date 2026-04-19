import 'package:flutter/material.dart';
import 'package:parkease_app/presentation/screens/booking/my_bookings_screen_v2.dart';
import 'package:parkease_app/presentation/screens/messages/messages_screen_v2.dart';
import 'package:parkease_app/presentation/screens/parking/search_screen.dart';
import 'package:parkease_app/presentation/screens/profile/profile_screen_v2.dart';
import 'package:parkease_app/presentation/widgets/app_bottom_nav_bar.dart';

class MainShell extends StatefulWidget {
  /// Optional: jump to a specific tab on entry (default 0 = Search)
  final int initialIndex;

  const MainShell({super.key, this.initialIndex = 0});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _currentIndex;

  // Screens are instantiated once and kept alive via IndexedStack
  static const List<Widget> _screens = [
    SearchScreenV2(),
    MyBookingsScreenV2(),
    MessagesScreenV2(),
    ProfileScreenV2(),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _onTabTapped(int index) {
    if (_currentIndex == index) return;
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }
}
