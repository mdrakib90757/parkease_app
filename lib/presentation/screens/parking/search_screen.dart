import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/models.dart';
import '../../providers/parking_provider.dart';
import '../../widgets/common_widgets.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  int _activeTab = 0;

  final List<_FilterChip> _filters = const [
    _FilterChip(label: 'সব', value: ParkingFilter.all),
    _FilterChip(label: 'কাছে', value: ParkingFilter.nearby),
    _FilterChip(label: 'সস্তা', value: ParkingFilter.cheap),
    _FilterChip(label: '⚡ EV', value: ParkingFilter.ev),
    _FilterChip(label: '🔒 নিরাপদ', value: ParkingFilter.secure),
  ];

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
    final activeFilter = parking.activeFilter;

    return Scaffold(
      backgroundColor: const Color(0xFFEDF5EE),
      body: Stack(
        children: [
          // ── Map area ──────────────────────────────────────────────────────
          _MapPlaceholder(spots: parking.spots),

          // ── Top bar ───────────────────────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                // Search bar
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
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
                        const SizedBox(width: 16),
                        const Icon(
                          Icons.search_rounded,
                          color: AppTheme.primary,
                          size: 22,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: parking.setSearch,
                            decoration: InputDecoration(
                              hintText: 'Dhanmondi, Dhaka',
                              hintStyle: GoogleFonts.nunito(
                                color: AppTheme.darkText,
                                fontSize: 15,
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 14,
                              ),
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.mic_none_rounded,
                          color: AppTheme.greyText,
                          size: 22,
                        ),
                        const SizedBox(width: 16),
                      ],
                    ),
                  ),
                ),

                // Filter chips
                SizedBox(
                  height: 42,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: _filters.length,
                    itemBuilder: (ctx, i) {
                      final isActive = activeFilter == _filters[i].value;
                      return GestureDetector(
                        onTap: () => parking.setFilter(_filters[i].value),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isActive ? AppTheme.primary : Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: Text(
                            _filters[i].label,
                            style: GoogleFonts.notoSansBengali(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: isActive
                                  ? Colors.white
                                  : AppTheme.darkText,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // ── Map controls ──────────────────────────────────────────────────
          Positioned(
            right: 16,
            bottom: 220,
            child: Column(
              children: [
                _MapButton(icon: Icons.my_location_rounded),
                const SizedBox(height: 8),
                _MapButton(icon: Icons.layers_rounded),
              ],
            ),
          ),

          // ── Bottom sheet ──────────────────────────────────────────────────
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: const BoxDecoration(color: Colors.transparent),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (parking.loadState == ParkingLoadState.loaded &&
                      parking.spots.isNotEmpty)
                    SizedBox(
                      height: 170,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: parking.spots.length,
                        itemBuilder: (ctx, i) {
                          final spot = parking.spots[i];
                          return SpotCard(
                            spot: spot,
                            onTap: () {
                              parking.selectSpot(spot);
                              Navigator.pushNamed(
                                context,
                                AppConstants.routeSpotDetail,
                              );
                            },
                          );
                        },
                      ),
                    ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _ParkerBottomNav(currentIndex: 0),
    );
  }
}

// Map price bubble overlay
class _MapPlaceholder extends StatelessWidget {
  final List<ParkingSpot> spots;
  const _MapPlaceholder({required this.spots});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFD8EDD9),
      child: CustomPaint(
        painter: _GridPainter(),
        child: Stack(
          children: [
            // Center dot
            const Center(child: _BlueDot()),
            // Price bubbles
            if (spots.isNotEmpty)
              Positioned(
                left: MediaQuery.of(context).size.width * 0.25,
                top: MediaQuery.of(context).size.height * 0.35,
                child: _PriceBubble(
                  price: spots.first.pricePerHour,
                  isSelected: true,
                ),
              ),
            if (spots.length > 1)
              Positioned(
                right: MediaQuery.of(context).size.width * 0.1,
                top: MediaQuery.of(context).size.height * 0.42,
                child: _PriceBubble(
                  price: spots[1].pricePerHour,
                  isSelected: false,
                ),
              ),
            // Best value badge
            if (spots.isNotEmpty)
              Positioned(
                left: MediaQuery.of(context).size.width * 0.38,
                bottom: 250,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Text(
                    'Best ৳${spots.first.pricePerHour.toInt()}',
                    style: GoogleFonts.nunito(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PriceBubble extends StatelessWidget {
  final double price;
  final bool isSelected;
  const _PriceBubble({required this.price, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? AppTheme.success : AppTheme.error,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8),
            ],
          ),
          child: Text(
            '৳${price.toInt()}/ঘণ্টা',
            style: GoogleFonts.notoSansBengali(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppTheme.darkText,
            ),
          ),
        ),
        Icon(
          Icons.arrow_drop_down_rounded,
          color: isSelected ? AppTheme.success : AppTheme.error,
          size: 20,
        ),
      ],
    );
  }
}

class _BlueDot extends StatelessWidget {
  const _BlueDot();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.3),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Container(
          width: 10,
          height: 10,
          decoration: const BoxDecoration(
            color: Colors.blue,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.4)
      ..strokeWidth = 1;
    const spacing = 40.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

class _MapButton extends StatelessWidget {
  final IconData icon;
  const _MapButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Icon(icon, color: AppTheme.darkText, size: 22),
    );
  }
}

class _FilterChip {
  final String label;
  final ParkingFilter value;
  const _FilterChip({required this.label, required this.value});
}

// ── Parker Bottom Nav ────────────────────────────────────────────────────────
class _ParkerBottomNav extends StatelessWidget {
  final int currentIndex;
  const _ParkerBottomNav({required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavItem(icon: Icons.search_rounded, label: 'খুঁজুন'),
      _NavItem(icon: Icons.bookmark_border_rounded, label: 'বুকিং'),
      _NavItem(icon: Icons.chat_bubble_outline_rounded, label: 'মেসেজ'),
      _NavItem(icon: Icons.person_outline_rounded, label: 'প্রোফাইল'),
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
                  items[i].label,
                  style: GoogleFonts.notoSansBengali(
                    fontSize: 10,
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
  final String label;
  const _NavItem({required this.icon, required this.label});
}
