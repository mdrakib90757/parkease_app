import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_theme.dart';

class PriceTag extends StatelessWidget {
  final double price;
  final String period;
  final bool isLarge;

  const PriceTag({
    super.key,
    required this.price,
    required this.period,
    this.isLarge = false,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '৳${price.toInt()}',
            style: GoogleFonts.nunito(
              fontSize: isLarge ? 24 : 16,
              fontWeight: FontWeight.w800,
              color: AppTheme.primary,
            ),
          ),
          TextSpan(
            text: '/$period',
            style: GoogleFonts.nunito(
              fontSize: isLarge ? 14 : 12,
              fontWeight: FontWeight.w500,
              color: AppTheme.greyText,
            ),
          ),
        ],
      ),
    );
  }
}
