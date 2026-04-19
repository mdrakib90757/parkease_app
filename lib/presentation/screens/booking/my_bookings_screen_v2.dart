import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_theme.dart';

class MyBookingsScreenV2 extends StatefulWidget {
  const MyBookingsScreenV2({super.key});

  @override
  State<MyBookingsScreenV2> createState() => _MyBookingsScreenV2State();
}

class _MyBookingsScreenV2State extends State<MyBookingsScreenV2>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _activeBookings = [
    {
      'spotName': 'ধানমন্ডি পার্কিং জোন',
      'spotNameEn': 'Dhanmondi Parking Zone',
      'date': '19 এপ্রিল, 2026',
      'time': 'সকাল ১০:০০ - দুপুর ১২:০০',
      'amount': 120,
      'status': 'Active',
      'id': 'PK-20240419-001',
    },
    {
      'spotName': 'গুলশান কমার্শিয়াল পার্কিং',
      'spotNameEn': 'Gulshan Commercial Parking',
      'date': '20 এপ্রিল, 2026',
      'time': 'বিকাল ৩:০০ - সন্ধ্যা ৬:০০',
      'amount': 180,
      'status': 'Upcoming',
      'id': 'PK-20240420-002',
    },
  ];

  final List<Map<String, dynamic>> _pastBookings = [
    {
      'spotName': 'মিরপুর পার্কিং সেন্টার',
      'spotNameEn': 'Mirpur Parking Center',
      'date': '10 এপ্রিল, 2026',
      'time': 'সকাল ৯:০০ - দুপুর ১১:০০',
      'amount': 100,
      'status': 'Completed',
      'id': 'PK-20240410-003',
    },
    {
      'spotName': 'উত্তরা মডেল পার্কিং',
      'spotNameEn': 'Uttara Model Parking',
      'date': '5 এপ্রিল, 2026',
      'time': 'দুপুর ১:০০ - বিকাল ৪:০০',
      'amount': 150,
      'status': 'Completed',
      'id': 'PK-20240405-004',
    },
    {
      'spotName': 'বনানী পার্কিং প্লাজা',
      'spotNameEn': 'Banani Parking Plaza',
      'date': '1 এপ্রিল, 2026',
      'time': 'সন্ধ্যা ৬:০০ - রাত ৯:০০',
      'amount': 90,
      'status': 'Cancelled',
      'id': 'PK-20240401-005',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildBookingList(_activeBookings, isActive: true),
                  _buildBookingList(_pastBookings, isActive: false),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'আমার বুকিং',
                style: GoogleFonts.notoSansBengali(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.darkNavy,
                ),
              ),
              Text(
                'My Bookings',
                style: GoogleFonts.nunito(
                  fontSize: 13,
                  color: AppTheme.greyText,
                ),
              ),
            ],
          ),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8),
              ],
            ),
            child: const Icon(
              Icons.filter_list_rounded,
              color: AppTheme.primary,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
        ],
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: AppTheme.primary,
          borderRadius: BorderRadius.circular(10),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.white,
        unselectedLabelColor: AppTheme.greyText,
        dividerColor: Colors.transparent,
        tabs: [
          Tab(
            child: Text(
              'সক্রিয় (Active)',
              style: GoogleFonts.notoSansBengali(
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Tab(
            child: Text(
              'পূর্ববর্তী (Past)',
              style: GoogleFonts.notoSansBengali(
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingList(
    List<Map<String, dynamic>> bookings, {
    required bool isActive,
  }) {
    if (bookings.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: bookings.length,
      itemBuilder: (context, index) {
        return _buildBookingCard(bookings[index], isActive: isActive);
      },
    );
  }

  Widget _buildBookingCard(
    Map<String, dynamic> booking, {
    required bool isActive,
  }) {
    final status = booking['status'] as String;
    Color statusColor;
    Color statusBg;

    switch (status) {
      case 'Active':
        statusColor = const Color(0xFF2ECC71);
        statusBg = const Color(0xFF2ECC71).withOpacity(0.1);
        break;
      case 'Upcoming':
        statusColor = AppTheme.primary;
        statusBg = AppTheme.primaryLight;
        break;
      case 'Cancelled':
        statusColor = const Color(0xFFFF3B30);
        statusBg = const Color(0xFFFF3B30).withOpacity(0.1);
        break;
      default:
        statusColor = AppTheme.greyText;
        statusBg = AppTheme.lightGrey;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          // Top colored accent bar
          Container(
            height: 4,
            decoration: BoxDecoration(
              color: statusColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            booking['spotName'],
                            style: GoogleFonts.notoSansBengali(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.darkNavy,
                            ),
                          ),
                          Text(
                            booking['spotNameEn'],
                            style: GoogleFonts.nunito(
                              fontSize: 11,
                              color: AppTheme.greyText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        status,
                        style: GoogleFonts.nunito(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: statusColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Divider(color: Color(0xFFE5E5EA), height: 1),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _buildBookingMeta(
                      icon: Icons.calendar_today_rounded,
                      text: booking['date'],
                    ),
                    const SizedBox(width: 16),
                    _buildBookingMeta(
                      icon: Icons.access_time_rounded,
                      text: booking['time'],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '#${booking['id']}',
                      style: GoogleFonts.nunito(
                        fontSize: 10,
                        color: AppTheme.greyText,
                      ),
                    ),
                    Text(
                      '৳ ${booking['amount']}.00',
                      style: GoogleFonts.nunito(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primary,
                      ),
                    ),
                  ],
                ),
                if (isActive) ...[
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFFF3B30)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                            minimumSize: const Size(0, 38),
                          ),
                          child: Text(
                            'বাতিল',
                            style: GoogleFonts.notoSansBengali(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFFFF3B30),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                            minimumSize: const Size(0, 38),
                          ),
                          child: Text(
                            'নেভিগেট',
                            style: GoogleFonts.notoSansBengali(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingMeta({required IconData icon, required String text}) {
    return Row(
      children: [
        Icon(icon, size: 12, color: AppTheme.greyText),
        const SizedBox(width: 4),
        Text(
          text,
          style: GoogleFonts.notoSansBengali(
            fontSize: 10,
            color: AppTheme.greyText,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppTheme.primaryLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.bookmark_border_rounded,
              color: AppTheme.primary,
              size: 34,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'কোনো বুকিং নেই',
            style: GoogleFonts.notoSansBengali(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.darkNavy,
            ),
          ),
          Text(
            'No bookings found',
            style: GoogleFonts.nunito(fontSize: 13, color: AppTheme.greyText),
          ),
        ],
      ),
    );
  }
}
