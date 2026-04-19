import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parkease_app/presentation/widgets/availability.dart';
import 'package:parkease_app/presentation/widgets/map_gridPainter.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../providers/parking_provider.dart';
import '../../widgets/common_widgets.dart';

class SpotDetailScreenV2 extends StatefulWidget {
  const SpotDetailScreenV2({super.key});

  @override
  State<SpotDetailScreenV2> createState() => _SpotDetailScreenV2State();
}

class _SpotDetailScreenV2State extends State<SpotDetailScreenV2> {
  int currentImageIndex = 0;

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
            elevation: 0,
            leading: _buildBackButton(),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8),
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
                  // Image counter
                  Positioned(
                    bottom: 12,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${currentImageIndex + 1}/12',
                        style: GoogleFonts.nunito(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title & Share
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              spot.name,
                              style: GoogleFonts.nunito(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.darkNavy,
                              ),
                            ),
                            Text(
                              spot.nameBn,
                              style: GoogleFonts.notoSansBengali(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.greyText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.share_outlined,
                          color: AppTheme.greyText,
                        ),
                        iconSize: 20,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Location
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: AppTheme.greyText,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '${spot.address} • ${spot.distanceKm} km দূরে',
                          style: GoogleFonts.nunito(
                            fontSize: 12,
                            color: AppTheme.greyText,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Features Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildFeatureItem(
                        icon: Icons.star_rounded,
                        label: spot.rating.toString(),
                        color: const Color(0xFFFFB800),
                      ),
                      if (spot.hasCCTV)
                        _buildFeatureItem(
                          icon: Icons.videocam_outlined,
                          label: 'CCTV',
                        ),
                      if (spot.hasEV)
                        _buildFeatureItem(
                          icon: Icons.electric_bolt_rounded,
                          label: 'EV',
                          color: Colors.green,
                        ),
                      if (spot.isCovered)
                        _buildFeatureItem(
                          icon: Icons.roofing_rounded,
                          label: 'Covered',
                        ),
                      if (!spot.hasCCTV && !spot.hasEV && !spot.isCovered)
                        _buildFeatureItem(
                          icon: Icons.local_parking_rounded,
                          label: 'Parking',
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'সময় নির্বাচন (Select Slot)',
                        style: GoogleFonts.notoSansBengali(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.darkText,
                        ),
                      ),
                      Text(
                        'সব দেখুন',
                        style: GoogleFonts.notoSansBengali(
                          fontSize: 12,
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
                        height: 70,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: p.slotOptions.length,
                          itemBuilder: (ctx, i) {
                            final isSelected = p.selectedSlotIndex == i;
                            final slot = p.slotOptions[i];
                            return GestureDetector(
                              onTap: () => p.selectSlot(i),
                              child: Container(
                                margin: const EdgeInsets.only(right: 8),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppTheme.primary
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppTheme.primary
                                        : const Color(0xFFE5E5EA),
                                    width: 1.5,
                                  ),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: AppTheme.primary.withOpacity(
                                              0.2,
                                            ),
                                            blurRadius: 8,
                                          ),
                                        ]
                                      : null,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      i == 0 ? 'Now' : 'Upcoming',
                                      style: GoogleFonts.nunito(
                                        fontSize: 10,
                                        color: isSelected
                                            ? Colors.white70
                                            : AppTheme.greyText,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      '${slot.hours} ঘণ্টা',
                                      style: GoogleFonts.notoSansBengali(
                                        fontSize: 12,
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

                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: AppTheme.lightGrey,
                          child: Text(
                            spot.hostName[0].toUpperCase(),
                            style: GoogleFonts.nunito(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              color: AppTheme.primary,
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
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.darkText,
                                ),
                              ),
                              Row(
                                children: [
                                  if (spot.isTopHost)
                                    const Icon(
                                      Icons.verified_rounded,
                                      size: 12,
                                      color: AppTheme.primary,
                                    ),
                                  if (spot.isTopHost) const SizedBox(width: 4),
                                  Text(
                                    spot.isTopHost
                                        ? 'Top Host • ${spot.hostRating}'
                                        : '${spot.hostRating}',
                                    style: GoogleFonts.nunito(
                                      fontSize: 11,
                                      color: AppTheme.greyText,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.chat_bubble_outline_rounded,
                            size: 14,
                            color: Colors.white,
                          ),
                          label: Text(
                            'Message',
                            style: GoogleFonts.nunito(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    'অবস্থান (Location)',
                    style: GoogleFonts.notoSansBengali(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.darkText,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 140,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD8EDD9),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CustomPaint(
                          size: const Size(double.infinity, 140),
                          painter: MapGridPainter(),
                        ),
                        const Icon(
                          Icons.location_on_rounded,
                          color: AppTheme.primary,
                          size: 36,
                        ),
                      ],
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                  'প্রতি ঘণ্টা (Hourly)',
                  style: GoogleFonts.notoSansBengali(
                    fontSize: 10,
                    color: AppTheme.greyText,
                  ),
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '৳${spot.pricePerHour.toInt()}',
                        style: GoogleFonts.nunito(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.primary,
                        ),
                      ),
                      TextSpan(
                        text: '/ঘণ্টা',
                        style: GoogleFonts.notoSansBengali(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.greyText,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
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
                    size: 16,
                  ),
                  label: Text(
                    '⚡ এখনই বুক করুন',
                    style: GoogleFonts.notoSansBengali(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                    minimumSize: const Size(0, 48),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackButton() {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8),
          ],
        ),
        child: const Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 16,
          color: AppTheme.darkText,
        ),
      ),
    );
  }

  Widget _buildFeatureItem({
    required IconData icon,
    required String label,
    Color? color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.lightGrey,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Icon(icon, color: color ?? AppTheme.primary, size: 18),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.nunito(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: AppTheme.darkText,
            ),
          ),
        ],
      ),
    );
  }
}
