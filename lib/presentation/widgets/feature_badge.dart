// Feature Badge
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parkease_app/core/theme/app_theme.dart';

class FeatureBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? iconColor;

  const FeatureBadge({
    super.key,
    required this.icon,
    required this.label,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.lightGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor ?? AppTheme.primary, size: 22),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.nunito(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppTheme.darkText,
            ),
          ),
        ],
      ),
    );
  }
}
