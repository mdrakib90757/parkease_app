import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parkease_app/presentation/widgets/grid_painter.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/models.dart';
import '../../providers/parking_provider.dart';
import '../../widgets/common_widgets.dart';

class SearchScreenV2 extends StatefulWidget {
  const SearchScreenV2({super.key});

  @override
  State<SearchScreenV2> createState() => _SearchScreenV2State();
}

class _SearchScreenV2State extends State<SearchScreenV2> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ParkingProvider>().loadSpots();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final parking = context.watch<ParkingProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: 150,
            child: _buildMapArea(parking),
          ),

          Positioned(top: 0, left: 0, right: 0, child: _buildTopSearchBar()),

          Positioned(right: 16, bottom: 280, child: _buildMapControls()),

          Positioned(
            left: 0,
            right: 0,
            bottom: 60,
            height: 150,
            child: _buildParkingCardsSection(parking),
          ),
        ],
      ),
    );
  }

  Widget _buildMapArea(ParkingProvider parking) {
    return Container(
      color: const Color(0xFFD8EDD9),
      child: Stack(
        children: [
          // Grid background
          CustomPaint(size: Size.infinite, painter: GridPainter()),

          // Center blue dot (User location)
          Center(
            child: Container(
              width: 14,
              height: 14,
              decoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
              child: Container(
                margin: const EdgeInsets.all(2),
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),

          // Price bubbles
          if (parking.spots.isNotEmpty) ...[
            // First bubble (green)
            Positioned(
              left: MediaQuery.of(context).size.width * 0.25,
              top: MediaQuery.of(context).size.height * 0.25,
              child: _buildPriceBubble(
                price: parking.spots[0].pricePerHour.toInt(),
                isGreen: true,
              ),
            ),
            // Second bubble (red)
            if (parking.spots.length > 1)
              Positioned(
                right: MediaQuery.of(context).size.width * 0.12,
                top: MediaQuery.of(context).size.height * 0.32,
                child: _buildPriceBubble(
                  price: parking.spots[1].pricePerHour.toInt(),
                  isGreen: false,
                ),
              ),
          ],

          // Best price badge
          Positioned(
            left: MediaQuery.of(context).size.width * 0.32,
            bottom: 200,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Best ৳${parking.spots.isNotEmpty ? parking.spots[0].pricePerHour.toInt() : 0}',
                style: GoogleFonts.nunito(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Price bubble
  Widget _buildPriceBubble({required int price, required bool isGreen}) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: isGreen
                  ? const Color(0xFF2ECC71)
                  : const Color(0xFFFF3B30),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 6),
            ],
          ),
          child: Text(
            '৳$price/ঘণ্টা',
            style: GoogleFonts.notoSansBengali(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ),
        Icon(
          Icons.arrow_drop_down_rounded,
          color: isGreen ? const Color(0xFF2ECC71) : const Color(0xFFFF3B30),
          size: 18,
        ),
      ],
    );
  }

  Widget _buildTopSearchBar() {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const SizedBox(width: 12),
                  const Icon(
                    Icons.search_rounded,
                    color: AppTheme.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: context.read<ParkingProvider>().setSearch,
                      decoration: InputDecoration(
                        hintText: 'Dhanmondi, Dhaka',
                        hintStyle: GoogleFonts.nunito(
                          color: const Color(0xFFBDBDBD),
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                        ),
                      ),
                      style: GoogleFonts.nunito(fontSize: 14),
                    ),
                  ),
                  const Icon(
                    Icons.mic_none_rounded,
                    color: AppTheme.greyText,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                ],
              ),
            ),
          ),
          // Filter Chips
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _buildFilterChip('সব', true),
                _buildFilterChip('কাছে', false),
                _buildFilterChip('সস্তা', false),
                _buildFilterChip('⚡ EV', false),
                _buildFilterChip('🔒 নিরাপদ', false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isActive) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? AppTheme.primary : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 4),
        ],
      ),
      child: Text(
        label,
        style: GoogleFonts.notoSansBengali(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isActive ? Colors.white : AppTheme.darkText,
        ),
      ),
    );
  }

  Widget _buildMapControls() {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8),
            ],
          ),
          child: const Icon(
            Icons.my_location_rounded,
            color: AppTheme.darkText,
            size: 20,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8),
            ],
          ),
          child: const Icon(
            Icons.layers_rounded,
            color: AppTheme.darkText,
            size: 20,
          ),
        ),
      ],
    );
  }

  Widget _buildParkingCardsSection(ParkingProvider parking) {
    if (parking.spots.isEmpty) {
      return const SizedBox();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: parking.spots.length,
        itemBuilder: (ctx, i) {
          final spot = parking.spots[i];
          return GestureDetector(
            onTap: () {
              parking.selectSpot(spot);
              Navigator.pushNamed(context, '/spot-detail');
            },
            child: Container(
              width: 180,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryLight,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(14),
                      ),
                    ),
                    child: const Center(
                      child: Text('🚗', style: TextStyle(fontSize: 32)),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                spot.nameBn,
                                style: GoogleFonts.notoSansBengali(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.darkText,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                '${spot.distanceKm}km দূরে',
                                style: GoogleFonts.nunito(
                                  fontSize: 10,
                                  color: AppTheme.greyText,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '৳${spot.pricePerHour.toInt()}',
                                style: GoogleFonts.nunito(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.primary,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryLight,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'বুক করুন',
                                  style: GoogleFonts.notoSansBengali(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
