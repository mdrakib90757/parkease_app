import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/models.dart';
import '../../providers/auth_provider.dart';
import '../../providers/host_provider.dart';
import '../../widgets/common_widgets.dart';

class HostHomeScreen extends StatefulWidget {
  const HostHomeScreen({super.key});

  @override
  State<HostHomeScreen> createState() => _HostHomeScreenState();
}

class _HostHomeScreenState extends State<HostHomeScreen> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HostProvider>().loadDashboard();
    });
  }

  @override
  Widget build(BuildContext context) {
    final host = context.watch<HostProvider>();
    final user = context.read<AuthProvider>().user;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: Column(
        children: [
          // Orange header
          Container(
            padding: const EdgeInsets.only(
              top: 52,
              left: 20,
              right: 20,
              bottom: 20,
            ),
            decoration: const BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top row
                Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.white.withOpacity(0.3),
                      child: Text(
                        user?.name.isNotEmpty == true
                            ? user!.name[0].toUpperCase()
                            : 'R',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 20,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'আসসালামু আলাইকুম / হ্যালো',
                            style: GoogleFonts.notoSansBengali(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Welcome back, ${user?.name ?? 'Rahman'}',
                            style: GoogleFonts.nunito(
                              fontSize: 13,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.notifications_outlined,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Stats grid
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        labelBn: 'আজকের আয় (Today\'s Earnings)',
                        value: '৳${host.todayEarnings.toInt()}',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(
                        labelBn: 'অকুপেন্সি (Occupancy)',
                        value: '${host.occupancyPercent}%',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        labelBn: 'সক্রিয় বুকিং (Active)',
                        value: '${host.activeBookings}',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(
                        labelBn: 'মাসিক মোট (Monthly)',
                        value: '৳${host.monthlyEarnings.toInt()}',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Weekly chart
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'সাপ্তাহিক আয় (Weekly Earnings)',
                                  style: GoogleFonts.notoSansBengali(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.darkText,
                                  ),
                                ),
                                Text(
                                  '৳${host.weeklyEarnings.toInt()}',
                                  style: GoogleFonts.nunito(
                                    fontSize: 26,
                                    fontWeight: FontWeight.w800,
                                    color: AppTheme.primary,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              'Last 7 Days',
                              style: GoogleFonts.nunito(
                                fontSize: 12,
                                color: AppTheme.greyText,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 120,
                          child: BarChart(
                            BarChartData(
                              alignment: BarChartAlignment.spaceAround,
                              maxY: 2500,
                              barTouchData: BarTouchData(enabled: false),
                              titlesData: FlTitlesData(
                                show: true,
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    getTitlesWidget: (val, _) {
                                      final days = host.weekDays;
                                      if (val.toInt() < days.length) {
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            top: 4,
                                          ),
                                          child: Text(
                                            days[val.toInt()],
                                            style: GoogleFonts.notoSansBengali(
                                              fontSize: 9,
                                              color: val.toInt() == 3
                                                  ? AppTheme.primary
                                                  : AppTheme.greyText,
                                              fontWeight: val.toInt() == 3
                                                  ? FontWeight.w700
                                                  : FontWeight.w400,
                                            ),
                                          ),
                                        );
                                      }
                                      return const SizedBox();
                                    },
                                  ),
                                ),
                                leftTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                                topTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                                rightTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                              ),
                              borderData: FlBorderData(show: false),
                              gridData: const FlGridData(show: false),
                              barGroups: List.generate(host.weeklyData.length, (
                                i,
                              ) {
                                return BarChartGroupData(
                                  x: i,
                                  barRods: [
                                    BarChartRodData(
                                      toY: host.weeklyData[i],
                                      color: i == 3
                                          ? AppTheme.primary
                                          : AppTheme.primary.withOpacity(0.3),
                                      width: 28,
                                      borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(8),
                                      ),
                                    ),
                                  ],
                                );
                              }),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Recent Bookings
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'সাম্প্রতিক বুকিং (Recent Bookings)',
                        style: GoogleFonts.notoSansBengali(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.darkText,
                        ),
                      ),
                      Text(
                        'সব দেখুন',
                        style: GoogleFonts.notoSansBengali(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...host.recentBookings.map((b) => _BookingItem(booking: b)),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () =>
            Navigator.pushNamed(context, AppConstants.routeAddListing),
        backgroundColor: AppTheme.primary,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: Text(
          '+ নতুন স্পট (New Spot)',
          style: GoogleFonts.notoSansBengali(
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
      bottomNavigationBar: _HostBottomNav(currentIndex: _currentIndex),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String labelBn;
  final String value;

  const _StatCard({required this.labelBn, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelBn,
            style: GoogleFonts.notoSansBengali(
              fontSize: 10,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.nunito(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _BookingItem extends StatelessWidget {
  final BookingModel booking;

  const _BookingItem({required this.booking});

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    Color statusBg;
    String statusBn;
    String statusEn;

    switch (booking.status) {
      case BookingStatus.active:
        statusColor = AppTheme.success;
        statusBg = AppTheme.success.withOpacity(0.1);
        statusBn = 'সক্রিয়';
        statusEn = 'Active';
        break;
      case BookingStatus.pending:
        statusColor = AppTheme.warning;
        statusBg = AppTheme.warning.withOpacity(0.1);
        statusBn = 'অপেক্ষমান';
        statusEn = 'Pending';
        break;
      default:
        statusColor = AppTheme.greyText;
        statusBg = AppTheme.lightGrey;
        statusBn = 'সম্পন্ন';
        statusEn = 'Done';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppTheme.lightGrey,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text('👤', style: TextStyle(fontSize: 22)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking.parkerName,
                  style: GoogleFonts.notoSansBengali(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.darkText,
                  ),
                ),
                Text(
                  'আজ, বিকেল ${booking.timeSlot}',
                  style: GoogleFonts.notoSansBengali(
                    fontSize: 12,
                    color: AppTheme.greyText,
                  ),
                ),
                Text(
                  '৳${booking.totalAmount.toInt()}.00',
                  style: GoogleFonts.nunito(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primary,
                  ),
                ),
              ],
            ),
          ),
          StatusChip(
            labelBn: statusBn,
            labelEn: statusEn,
            color: statusColor,
            bgColor: statusBg,
          ),
        ],
      ),
    );
  }
}

class _HostBottomNav extends StatelessWidget {
  final int currentIndex;

  const _HostBottomNav({required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavItem(icon: Icons.home_filled, labelBn: 'হোম (Home)'),
      _NavItem(
        icon: Icons.calendar_today_outlined,
        labelBn: 'বুকিং (Bookings)',
      ),
      _NavItem(icon: Icons.location_on_outlined, labelBn: 'স্পট (Spots)'),
      _NavItem(icon: Icons.person_outline, labelBn: 'প্রোফাইল (Profile)'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (i) {
          final active = i == currentIndex;
          return GestureDetector(
            onTap: () {},
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  items[i].icon,
                  color: active ? AppTheme.primary : AppTheme.greyText,
                  size: 24,
                ),
                const SizedBox(height: 4),
                Text(
                  items[i].labelBn,
                  style: GoogleFonts.notoSansBengali(
                    fontSize: 9,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    color: active ? AppTheme.primary : AppTheme.greyText,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String labelBn;
  const _NavItem({required this.icon, required this.labelBn});
}
