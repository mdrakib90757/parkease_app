import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../providers/parking_provider.dart';
import '../../widgets/common_widgets.dart';

class SpotDetailScreen extends StatelessWidget {
  const SpotDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final parking = context.watch<ParkingProvider>();
    final spot = parking.selectedSpot;
    if (spot == null) return const SizedBox();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: Colors.white,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 16,
                  color: AppTheme.darkText,
                ),
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: AvailabilityBadge(isAvailable: spot.isAvailable),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  Container(
                    color: AppTheme.primaryLight,
                    child: const Center(
                      child: Text('🚗', style: TextStyle(fontSize: 80)),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.photo_library_outlined,
                            color: Colors.white,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '1/12',
                            style: GoogleFonts.nunito(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title + Share
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          spot.name,
                          style: GoogleFonts.nunito(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.darkNavy,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.share_outlined,
                          color: AppTheme.greyText,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: AppTheme.greyText,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${spot.address}. ${spot.distanceKm} km away',
                          style: GoogleFonts.nunito(
                            fontSize: 13,
                            color: AppTheme.greyText,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Feature badges
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      FeatureBadge(
                        icon: Icons.star_rounded,
                        label: spot.rating.toString(),
                        iconColor: const Color(0xFFFFB800),
                      ),
                      if (spot.hasCCTV)
                        const FeatureBadge(
                          icon: Icons.videocam_outlined,
                          label: 'CCTV',
                        ),
                      if (spot.hasEV)
                        FeatureBadge(
                          icon: Icons.electric_bolt_rounded,
                          label: 'EV',
                          iconColor: Colors.green,
                        ),
                      if (spot.isCovered)
                        const FeatureBadge(
                          icon: Icons.roofing_rounded,
                          label: 'Covered',
                        ),
                      if (!spot.hasCCTV && !spot.hasEV && !spot.isCovered)
                        const FeatureBadge(
                          icon: Icons.local_parking_rounded,
                          label: 'Parking',
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Slot selector
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'সময় নির্বাচন করুন (Select Slot)',
                        style: GoogleFonts.notoSansBengali(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.darkText,
                        ),
                      ),
                      Text(
                        'সব দেখুন (All)',
                        style: GoogleFonts.nunito(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Consumer<ParkingProvider>(
                    builder: (ctx, p, _) {
                      return SizedBox(
                        height: 72,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: p.slotOptions.length,
                          itemBuilder: (ctx, i) {
                            final isSelected = p.selectedSlotIndex == i;
                            final slot = p.slotOptions[i];
                            return GestureDetector(
                              onTap: () => p.selectSlot(i),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                margin: const EdgeInsets.only(right: 10),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppTheme.primary
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppTheme.primary
                                        : const Color(0xFFE5E5EA),
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      i == 0 ? 'Now' : 'Upcoming',
                                      style: GoogleFonts.nunito(
                                        fontSize: 11,
                                        color: isSelected
                                            ? Colors.white70
                                            : AppTheme.greyText,
                                      ),
                                    ),
                                    Text(
                                      '${slot.hours} ঘণ্টা',
                                      style: GoogleFonts.notoSansBengali(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: isSelected
                                            ? Colors.white
                                            : AppTheme.darkText,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),

                  // Host info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: AppTheme.lightGrey,
                          child: Text(
                            spot.hostName[0],
                            style: GoogleFonts.nunito(
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                spot.hostName,
                                style: GoogleFonts.nunito(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.darkText,
                                ),
                              ),
                              Row(
                                children: [
                                  if (spot.isTopHost)
                                    const Icon(
                                      Icons.verified_rounded,
                                      size: 14,
                                      color: AppTheme.primary,
                                    ),
                                  const SizedBox(width: 4),
                                  Text(
                                    spot.isTopHost
                                        ? 'Top Host • ${spot.hostRating} rating'
                                        : '${spot.hostRating} rating',
                                    style: GoogleFonts.nunito(
                                      fontSize: 12,
                                      color: AppTheme.greyText,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.chat_bubble_outline_rounded,
                            size: 14,
                            color: AppTheme.primary,
                          ),
                          label: Text(
                            'Message',
                            style: GoogleFonts.nunito(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.primary,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppTheme.primary),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            minimumSize: Size.zero,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Location
                  Text(
                    'অবস্থান (Location)',
                    style: GoogleFonts.notoSansBengali(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.darkText,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 160,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD8EDD9),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CustomPaint(
                            size: const Size(double.infinity, 160),
                            painter: _MapGridPainter(),
                          ),
                          const Icon(
                            Icons.location_on_rounded,
                            color: AppTheme.primary,
                            size: 40,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'প্রতি ঘণ্টা(Hourly)',
                  style: GoogleFonts.notoSansBengali(
                    fontSize: 11,
                    color: AppTheme.greyText,
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      '৳${spot.pricePerHour.toInt()}',
                      style: GoogleFonts.nunito(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primary,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '৳70',
                      style: GoogleFonts.nunito(
                        fontSize: 14,
                        color: AppTheme.greyText,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Consumer<ParkingProvider>(
                builder: (ctx, p, _) => ElevatedButton.icon(
                  onPressed: () async {
                    final booking = await p.bookSpot();
                    if (booking != null && ctx.mounted) {
                      Navigator.pushNamed(
                        ctx,
                        AppConstants.routeBookingConfirm,
                      );
                    }
                  },
                  icon: const Icon(
                    Icons.electric_bolt_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                  label: Text(
                    '⚡ এখনই বুক করুন (Book Now)',
                    style: GoogleFonts.notoSansBengali(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32),
                    ),
                    minimumSize: const Size(0, 52),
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

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.4)
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 30) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += 30) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
