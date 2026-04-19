

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parkease_app/core/constants/app_constants.dart';
import 'package:parkease_app/core/theme/app_theme.dart';
import 'package:parkease_app/data/models/models.dart';
import 'package:parkease_app/presentation/providers/auth_provider.dart';
import 'package:provider/provider.dart';

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.lightGrey,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back_ios_new_rounded, size: 16),
          ),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Center(
                child: Text(
                  'P',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              'ParkEase',
              style: GoogleFonts.nunito(
                fontWeight: FontWeight.w800,
                color: AppTheme.darkNavy,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Text(
                  'আপনি কি করতে চান?',
                  style: GoogleFonts.notoSansBengali(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.darkNavy,
                  ),
                ),
                Text(
                  'What do you want to do?',
                  style: GoogleFonts.nunito(
                    fontSize: 16,
                    color: AppTheme.greyText,
                  ),
                ),
                const SizedBox(height: 48),

                // Finding parking
                _RoleCard(
                  emoji: '🚗',
                  emojiBg: AppTheme.primaryLight,
                  titleBn: 'পার্কিং খুঁজছি',
                  titleEn: 'Finding parking',
                  onTap: () async {
                    await context.read<AuthProvider>().setUserRole(
                      UserRole.parker,
                    );
                    if (context.mounted) {
                      Navigator.pushReplacementNamed(
                        context,
                        AppConstants.routeSearch,
                      );
                    }
                  },
                ),
                const SizedBox(height: 24),

                // Renting out
                _RoleCard(
                  emoji: '🏠',
                  emojiBg: const Color(0xFFE8F5E9),
                  titleBn: 'স্পট ভাড়া দেব',
                  titleEn: 'Will rent out spot',
                  onTap: () async {
                    await context.read<AuthProvider>().setUserRole(
                      UserRole.host,
                    );
                    if (context.mounted) {
                      Navigator.pushReplacementNamed(
                        context,
                        AppConstants.routeHostHome,
                      );
                    }
                  },
                ),
                const SizedBox(height: 32),

                // Tips box
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFE5E5EA),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: const BoxDecoration(
                          color: AppTheme.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text(
                            'i',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'টিপস (Tips)',
                              style: GoogleFonts.nunito(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.darkText,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'আপনি পরে প্রোফাইল সেটিংস থেকে আপনার ভূমিকা পরিবর্তন করতে পারবেন।',
                              style: GoogleFonts.notoSansBengali(
                                fontSize: 12,
                                color: AppTheme.greyText,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      // bottomNavigationBar: Container(
      //   color: Colors.white,
      //   padding: const EdgeInsets.symmetric(vertical: 12),
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceAround,
      //     children: [
      //       _BottomNavItem(
      //         icon: Icons.home_filled,
      //         label: 'HOME',
      //         active: true,
      //       ),
      //       _BottomNavItem(
      //         icon: Icons.calendar_today_outlined,
      //         label: 'BOOKINGS',
      //       ),
      //       _BottomNavItem(icon: Icons.notifications_outlined, label: 'ALERTS'),
      //       _BottomNavItem(icon: Icons.person_outline, label: 'PROFILE'),
      //     ],
      //   ),
      // ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String emoji;
  final Color emojiBg;
  final String titleBn;
  final String titleEn;
  final VoidCallback onTap;

  const _RoleCard({
    required this.emoji,
    required this.emojiBg,
    required this.titleBn,
    required this.titleEn,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: emojiBg,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 32)),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titleBn,
                    style: GoogleFonts.notoSansBengali(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.darkNavy,
                    ),
                  ),
                  Text(
                    titleEn,
                    style: GoogleFonts.nunito(
                      fontSize: 14,
                      color: AppTheme.greyText,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppTheme.lightGrey,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward_rounded,
                color: AppTheme.primary,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

