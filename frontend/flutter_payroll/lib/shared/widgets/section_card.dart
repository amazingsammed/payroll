import 'package:flutter/material.dart';

import '../constant/colors.dart';

/// A titled card with a coloured header strip, used across the sales and
/// purchase forms to group related fields under an icon + heading.
class SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  /// When false the body is flush to the card edges (e.g. a table that draws
  /// its own padding); otherwise the body is inset by 16.
  final bool padded;

  const SectionCard({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
    this.padded = true,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 14),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: MyAppColors.secondary.withValues(alpha: 0.06),
            child: Row(
              children: [
                Icon(icon, size: 18, color: MyAppColors.secondary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: MyAppColors.secondary,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: padded ? const EdgeInsets.all(16) : EdgeInsets.zero,
            child: child,
          ),
        ],
      ),
    );
  }
}
