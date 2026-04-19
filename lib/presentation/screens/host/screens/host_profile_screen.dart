import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parkease_app/core/theme/app_theme.dart';
import 'package:parkease_app/presentation/providers/auth_provider.dart';
import 'package:parkease_app/presentation/providers/host_provider.dart';
import 'package:provider/provider.dart';

class HostProfileScreen extends StatelessWidget {
  const HostProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.read<AuthProvider>().user;
    final host = context.watch<HostProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(user),
            const SizedBox(height: 16),
            _buildHostStatsRow(host),
            const SizedBox(height: 20),
            _buildVerificationCard(),
            const SizedBox(height: 16),
            _buildMenuSection(context),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(user) {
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
                    user?.name.isNotEmpty == true
                        ? user!.name[0].toUpperCase()
                        : 'H',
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
            user?.name ?? 'রহমান হোসেন',
            style: GoogleFonts.notoSansBengali(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppTheme.darkNavy,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.home_rounded,
                      size: 12,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Host',
                      style: GoogleFonts.nunito(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                      'Top Host',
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
              'প্রোফাইল সম্পাদনা',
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

  Widget _buildHostStatsRow(HostProvider host) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _buildStatCard(
            '৳ ${host.monthlyEarnings.toInt()}',
            'মাসিক আয়',
            Icons.account_balance_wallet_rounded,
          ),
          const SizedBox(width: 12),
          _buildStatCard(
            '${host.activeBookings}',
            'সক্রিয় বুকিং',
            Icons.bookmark_rounded,
          ),
          const SizedBox(width: 12),
          _buildStatCard(
            '${host.occupancyPercent}%',
            'অকুপেন্সি',
            Icons.donut_large_rounded,
          ),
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
                fontSize: 13,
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

  Widget _buildVerificationCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFF2ECC71).withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFF2ECC71).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.shield_rounded,
                color: Color(0xFF2ECC71),
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ভেরিফাইড হোস্ট',
                    style: GoogleFonts.notoSansBengali(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.darkNavy,
                    ),
                  ),
                  Text(
                    'NID, Bank account verified',
                    style: GoogleFonts.nunito(
                      fontSize: 11,
                      color: AppTheme.greyText,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.check_circle_rounded,
              color: Color(0xFF2ECC71),
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuSection(BuildContext context) {
    final menuItems = [
      {
        'icon': Icons.account_balance_outlined,
        'title': 'পেআউট সেটিংস',
        'subtitle': 'Payout Settings',
        'color': const Color(0xFF5856D6),
      },
      {
        'icon': Icons.bar_chart_rounded,
        'title': 'আয়ের রিপোর্ট',
        'subtitle': 'Earnings Report',
        'color': const Color(0xFF34C759),
      },
      {
        'icon': Icons.notifications_none_rounded,
        'title': 'নোটিফিকেশন',
        'subtitle': 'Notifications',
        'color': const Color(0xFFFF9500),
      },
      {
        'icon': Icons.support_agent_outlined,
        'title': 'হোস্ট সাপোর্ট',
        'subtitle': 'Host Support',
        'color': const Color(0xFF5AC8FA),
      },
      {
        'icon': Icons.policy_outlined,
        'title': 'হোস্ট নির্দেশিকা',
        'subtitle': 'Host Guidelines',
        'color': AppTheme.primary,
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
