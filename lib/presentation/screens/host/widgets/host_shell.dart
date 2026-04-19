import 'package:flutter/material.dart';
import 'package:parkease_app/presentation/screens/host/screens/host_bookings_screen.dart';
import 'package:parkease_app/presentation/screens/host/screens/host_home_screen.dart';
import 'package:parkease_app/presentation/screens/host/screens/host_profile_screen.dart';
import 'package:parkease_app/presentation/screens/host/screens/host_spots_screen.dart';

import 'host_bottom_nav_bar.dart';

class HostShell extends StatefulWidget {
  final int initialIndex;

  const HostShell({super.key, this.initialIndex = 0});

  @override
  State<HostShell> createState() => _HostShellState();
}

class _HostShellState extends State<HostShell> {
  late int _currentIndex;

  static const List<Widget> _screens = [
    HostHomeScreen(),
    HostBookingsScreen(),
    HostSpotsScreen(),
    HostProfileScreen(),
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
      bottomNavigationBar: HostBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }
}
