import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parkease_app/core/constants/app_constants.dart';
import 'package:parkease_app/core/theme/app_theme.dart';
import 'package:provider/provider.dart';

class HostSpotsScreen extends StatefulWidget {
  const HostSpotsScreen({super.key});

  @override
  State<HostSpotsScreen> createState() => _HostSpotsScreenState();
}

class _HostSpotsScreenState extends State<HostSpotsScreen> {
  // Mock spot data
  final List<Map<String, dynamic>> _spots = [
    {
      'name': 'ধানমন্ডি গ্যারেজ',
      'nameEn': 'Dhanmondi Garage',
      'address': 'রোড ৫, ধানমন্ডি, ঢাকা',
      'price': 80,
      'totalSlots': 6,
      'activeSlots': 4,
      'isActive': true,
      'rating': 4.7,
      'totalBookings': 38,
    },
    {
      'name': 'গুলশান পার্কিং',
      'nameEn': 'Gulshan Parking',
      'address': 'গুলশান-২ সার্কেল, ঢাকা',
      'price': 120,
      'totalSlots': 10,
      'activeSlots': 6,
      'isActive': true,
      'rating': 4.5,
      'totalBookings': 62,
    },
    {
      'name': 'বনানী ক্লোজড পার্কিং',
      'nameEn': 'Banani Covered Parking',
      'address': 'রোড ১৭, বনানী, ঢাকা',
      'price': 100,
      'totalSlots': 4,
      'activeSlots': 0,
      'isActive': false,
      'rating': 4.2,
      'totalBookings': 15,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: _spots.isEmpty
                  ? _buildEmptyState(context)
                  : ListView.builder(
                      padding: const EdgeInsets.all(20),
                      itemCount: _spots.length,
                      itemBuilder: (context, index) =>
                          _SpotCard(spot: _spots[index]),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        onPressed: () =>
            Navigator.pushNamed(context, AppConstants.routeAddListing),
        backgroundColor: AppTheme.primary,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: Text(
          'নতুন স্পট',
          style: GoogleFonts.notoSansBengali(
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'আমার স্পটসমূহ',
                style: GoogleFonts.notoSansBengali(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.darkNavy,
                ),
              ),
              Text(
                'My Spots (${_spots.length})',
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
              Icons.search_rounded,
              color: AppTheme.primary,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppTheme.primaryLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.location_on_outlined,
              color: AppTheme.primary,
              size: 38,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'কোনো স্পট নেই',
            style: GoogleFonts.notoSansBengali(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppTheme.darkNavy,
            ),
          ),
          Text(
            'No spots listed yet',
            style: GoogleFonts.nunito(fontSize: 13, color: AppTheme.greyText),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () =>
                Navigator.pushNamed(context, AppConstants.routeAddListing),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              minimumSize: const Size(0, 48),
              padding: const EdgeInsets.symmetric(horizontal: 24),
            ),
            icon: const Icon(Icons.add_rounded, color: Colors.white, size: 18),
            label: Text(
              'প্রথম স্পট যোগ করুন',
              style: GoogleFonts.notoSansBengali(
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpotCard extends StatelessWidget {
  final Map<String, dynamic> spot;

  const _SpotCard({required this.spot});

  @override
  Widget build(BuildContext context) {
    final bool isActive = spot['isActive'] as bool;
    final int activeSlots = spot['activeSlots'] as int;
    final int totalSlots = spot['totalSlots'] as int;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Image area
          Container(
            height: 110,
            decoration: BoxDecoration(
              color: isActive ? AppTheme.primaryLight : AppTheme.lightGrey,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
            ),
            child: Stack(
              children: [
                const Center(child: Text('🚗', style: TextStyle(fontSize: 48))),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: isActive
                          ? const Color(0xFF2ECC71)
                          : const Color(0xFFFF3B30),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      isActive ? 'সক্রিয়' : 'নিষ্ক্রিয়',
                      style: GoogleFonts.notoSansBengali(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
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
                            spot['name'],
                            style: GoogleFonts.notoSansBengali(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.darkNavy,
                            ),
                          ),
                          Text(
                            spot['nameEn'],
                            style: GoogleFonts.nunito(
                              fontSize: 12,
                              color: AppTheme.greyText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '৳${spot['price']}',
                          style: GoogleFonts.nunito(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.primary,
                          ),
                        ),
                        Text(
                          'প্রতি ঘণ্টা',
                          style: GoogleFonts.notoSansBengali(
                            fontSize: 10,
                            color: AppTheme.greyText,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 12,
                      color: AppTheme.greyText,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        spot['address'],
                        style: GoogleFonts.notoSansBengali(
                          fontSize: 11,
                          color: AppTheme.greyText,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Slot progress bar
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'স্লট অকুপেন্সি',
                          style: GoogleFonts.notoSansBengali(
                            fontSize: 10,
                            color: AppTheme.greyText,
                          ),
                        ),
                        Text(
                          '$activeSlots/$totalSlots',
                          style: GoogleFonts.nunito(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.darkText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: totalSlots > 0 ? activeSlots / totalSlots : 0,
                        minHeight: 6,
                        backgroundColor: AppTheme.lightGrey,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          activeSlots == totalSlots
                              ? const Color(0xFFFF3B30)
                              : const Color(0xFF2ECC71),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _statPill(
                      Icons.star_rounded,
                      '${spot['rating']}',
                      const Color(0xFFFFB800),
                    ),
                    const SizedBox(width: 8),
                    _statPill(
                      Icons.bookmark_rounded,
                      '${spot['totalBookings']} বুকিং',
                      AppTheme.primary,
                    ),
                    const Spacer(),
                    // Toggle switch
                    Transform.scale(
                      scale: 0.8,
                      child: Switch(
                        value: isActive,
                        onChanged: (_) {},
                        activeColor: AppTheme.primary,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryLight,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.edit_outlined,
                          size: 16,
                          color: AppTheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statPill(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: GoogleFonts.notoSansBengali(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
