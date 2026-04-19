import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';

class ProfileScreenV2 extends StatelessWidget {
  const ProfileScreenV2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(context),
            const SizedBox(height: 16),
            _buildStatsRow(),
            const SizedBox(height: 20),
            _buildVehicleSection(),
            const SizedBox(height: 16),
            _buildMenuSection(context),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 60, 20, 28),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  color: AppTheme.primaryLight,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppTheme.primary, width: 2),
                ),
                child: Center(
                  child: Text(
                    'RM',
                    style: GoogleFonts.nunito(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.primary,
                    ),
                  ),
                ),
              ),
              Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(
                  color: AppTheme.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.camera_alt_rounded,
                  color: Colors.white,
                  size: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'রিয়াদ মাহমুদ',
            style: GoogleFonts.notoSansBengali(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppTheme.darkNavy,
            ),
          ),
          Text(
            'Riyad Mahmud',
            style: GoogleFonts.nunito(fontSize: 13, color: AppTheme.greyText),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.phone_rounded,
                size: 12,
                color: AppTheme.greyText,
              ),
              const SizedBox(width: 4),
              Text(
                '+880 1712-345678',
                style: GoogleFonts.nunito(
                  fontSize: 12,
                  color: AppTheme.greyText,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF2ECC71).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.verified_rounded,
                      size: 10,
                      color: Color(0xFF2ECC71),
                    ),
                    const SizedBox(width: 3),
                    Text(
                      'Verified',
                      style: GoogleFonts.nunito(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF2ECC71),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(
              Icons.edit_outlined,
              size: 14,
              color: AppTheme.primary,
            ),
            label: Text(
              'প্রোফাইল সম্পাদনা করুন',
              style: GoogleFonts.notoSansBengali(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppTheme.primary,
              ),
            ),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppTheme.primary),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              minimumSize: const Size(160, 38),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _buildStatCard('১২', 'মোট বুকিং', Icons.bookmark_rounded),
          const SizedBox(width: 12),
          _buildStatCard(
            '৳ ১,৪৬০',
            'মোট খরচ',
            Icons.account_balance_wallet_rounded,
          ),
          const SizedBox(width: 12),
          _buildStatCard('4.8 ★', 'রেটিং', Icons.star_rounded),
        ],
      ),
    );
  }

  Widget _buildStatCard(String value, String label, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: AppTheme.primary, size: 20),
            const SizedBox(height: 6),
            Text(
              value,
              style: GoogleFonts.nunito(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: AppTheme.darkNavy,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.notoSansBengali(
                fontSize: 9,
                color: AppTheme.greyText,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVehicleSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'আমার গাড়ি',
                style: GoogleFonts.notoSansBengali(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.darkText,
                ),
              ),
              Text(
                '+ যোগ করুন',
                style: GoogleFonts.notoSansBengali(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text('🚗', style: TextStyle(fontSize: 26)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Toyota Corolla',
                        style: GoogleFonts.nunito(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.darkNavy,
                        ),
                      ),
                      Text(
                        'Dhaka Metro • ঢাকা মেট্রো গ ১১-২৩৪৫',
                        style: GoogleFonts.notoSansBengali(
                          fontSize: 11,
                          color: AppTheme.greyText,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2ECC71).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Primary',
                    style: GoogleFonts.nunito(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF2ECC71),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuSection(BuildContext context) {
    final menuItems = [
      {
        'icon': Icons.location_on_outlined,
        'title': 'সেভ করা স্থান',
        'subtitle': 'Saved Places',
        'color': AppTheme.primary,
      },
      {
        'icon': Icons.payment_outlined,
        'title': 'পেমেন্ট পদ্ধতি',
        'subtitle': 'Payment Methods',
        'color': const Color(0xFF5856D6),
      },
      {
        'icon': Icons.notifications_none_rounded,
        'title': 'নোটিফিকেশন',
        'subtitle': 'Notifications',
        'color': const Color(0xFFFF9500),
      },
      {
        'icon': Icons.shield_outlined,
        'title': 'গোপনীয়তা ও নিরাপত্তা',
        'subtitle': 'Privacy & Security',
        'color': const Color(0xFF34C759),
      },
      {
        'icon': Icons.help_outline_rounded,
        'title': 'সাহায্য ও সহায়তা',
        'subtitle': 'Help & Support',
        'color': const Color(0xFF5AC8FA),
      },
      {
        'icon': Icons.logout_rounded,
        'title': 'লগ আউট',
        'subtitle': 'Logout',
        'color': const Color(0xFFFF3B30),
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10),
          ],
        ),
        child: ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: menuItems.length,
          separatorBuilder: (_, __) =>
              const Divider(color: Color(0xFFE5E5EA), height: 1, indent: 56),
          itemBuilder: (context, index) {
            final item = menuItems[index];
            final isLast = index == menuItems.length - 1;

            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 2,
              ),
              leading: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: (item['color'] as Color).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  item['icon'] as IconData,
                  color: item['color'] as Color,
                  size: 18,
                ),
              ),
              title: Text(
                item['title'] as String,
                style: GoogleFonts.notoSansBengali(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: isLast ? const Color(0xFFFF3B30) : AppTheme.darkNavy,
                ),
              ),
              subtitle: Text(
                item['subtitle'] as String,
                style: GoogleFonts.nunito(
                  fontSize: 10,
                  color: AppTheme.greyText,
                ),
              ),
              trailing: isLast
                  ? null
                  : const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 13,
                      color: AppTheme.greyText,
                    ),
              onTap: () {},
            );
          },
        ),
      ),
    );
  }
}
