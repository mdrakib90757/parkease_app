import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/models.dart';
import '../../providers/parking_provider.dart';
import '../../widgets/common_widgets.dart';

class BookingConfirmScreenV2 extends StatefulWidget {
  const BookingConfirmScreenV2({super.key});

  @override
  State<BookingConfirmScreenV2> createState() => _BookingConfirmScreenV2State();
}

class _BookingConfirmScreenV2State extends State<BookingConfirmScreenV2>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _scaleAnim = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.elasticOut),
    );

    _fadeAnim = Tween<double>(begin: 0, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: const Interval(0.3, 1.0)),
    );

    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final booking = context.read<ParkingProvider>().lastBooking;
    if (booking == null) return const SizedBox();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 24),

              ScaleTransition(
                scale: _scaleAnim,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2ECC71).withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        color: Color(0xFF2ECC71),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              FadeTransition(
                opacity: _fadeAnim,
                child: Column(
                  children: [
                    Text(
                      'বুকিং নিশ্চিত! 🎉',
                      style: GoogleFonts.notoSansBengali(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.darkNavy,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Booking Confirmed!',
                      style: GoogleFonts.nunito(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.greyText,
                      ),
                    ),
                    const SizedBox(height: 24),

                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 16,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'LOCATION / অবস্থান',
                                style: GoogleFonts.nunito(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.primary,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFF2ECC71,
                                  ).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: const Color(0xFF2ECC71),
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  'PAID',
                                  style: GoogleFonts.nunito(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFF2ECC71),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          // Spot Info
                          Text(
                            booking.spotNameBn,
                            style: GoogleFonts.notoSansBengali(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.darkNavy,
                            ),
                          ),
                          Text(
                            booking.spotName,
                            style: GoogleFonts.nunito(
                              fontSize: 12,
                              color: AppTheme.greyText,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Divider(color: Color(0xFFE5E5EA)),
                          const SizedBox(height: 16),

                          // Details Grid
                          Row(
                            children: [
                              Expanded(
                                child: _buildInfoCell(
                                  label: 'DATE / তারিখ',
                                  value:
                                      '${booking.date.day} অক্টোবর, ${booking.date.year}',
                                ),
                              ),
                              Expanded(
                                child: _buildInfoCell(
                                  label: 'DURATION / সময়কাল',
                                  value: '${booking.durationHours} ঘণ্টা',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          Row(
                            children: [
                              Expanded(
                                child: _buildInfoCell(
                                  label: 'TOTAL / মোট',
                                  value: '৳ ${booking.totalAmount.toInt()}.00',
                                  valueColor: AppTheme.primary,
                                ),
                              ),
                              Expanded(
                                child: _buildInfoCell(
                                  label: 'STATUS / অবস্থা',
                                  value: 'Active',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: AppTheme.primary.withOpacity(0.3),
                          width: 2,
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF3E0),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: QrImageView(
                              data: booking.id,
                              version: QrVersions.auto,
                              size: 140,
                              backgroundColor: const Color(0xFFFFF3E0),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Booking ID: #${booking.id}',
                            style: GoogleFonts.nunito(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.darkText,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'পার্কিং এ প্রবেশের সময় এই কিউআর কোডটি স্ক্যান করুন।',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.notoSansBengali(
                              fontSize: 11,
                              color: AppTheme.greyText,
                              height: 1.4,
                            ),
                          ),
                          Text(
                            'Scan this QR code at the entrance.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.nunito(
                              fontSize: 11,
                              color: AppTheme.greyText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.share_outlined,
                              size: 16,
                              color: AppTheme.primary,
                            ),
                            label: Text(
                              '< শেয়ার',
                              style: GoogleFonts.notoSansBengali(
                                fontWeight: FontWeight.w700,
                                color: AppTheme.primary,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: AppTheme.primary),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(28),
                              ),
                              minimumSize: const Size(0, 48),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => Navigator.pushReplacementNamed(
                              context,
                              AppConstants.routeSearch,
                            ),
                            icon: const Icon(
                              Icons.navigation_rounded,
                              size: 16,
                              color: Colors.white,
                            ),
                            label: Text(
                              'নেভিগেট',
                              style: GoogleFonts.notoSansBengali(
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
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Cancel Link
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'বুকিং বাতিল করতে চান? / Cancel booking?',
                        style: GoogleFonts.nunito(
                          fontSize: 12,
                          color: AppTheme.greyText,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCell({
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.nunito(
            fontSize: 9,
            fontWeight: FontWeight.w600,
            color: AppTheme.greyText,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.notoSansBengali(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: valueColor ?? AppTheme.darkText,
          ),
        ),
      ],
    );
  }
}
