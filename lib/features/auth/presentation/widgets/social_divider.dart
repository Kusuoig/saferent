import 'package:flutter/material.dart';
import '../../../../core/theme/saferent_colors.dart';

class SocialDivider extends StatelessWidget {
  const SocialDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;

    return Row(
      children: [
        Expanded(child: Divider(color: colors.divider)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'o continúa con',
            style: TextStyle(color: colors.textMuted, fontSize: 14),
          ),
        ),
        Expanded(child: Divider(color: colors.divider)),
      ],
    );
  }
}
