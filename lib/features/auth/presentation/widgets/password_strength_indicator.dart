import 'package:flutter/material.dart';
import '../../../../core/theme/saferent_colors.dart';

class PasswordStrengthIndicator extends StatelessWidget {
  final String password;

  const PasswordStrengthIndicator({super.key, required this.password});

  int _calculateScore() {
    if (password.isEmpty) return 0;
    int score = 0;
    if (password.length >= 8) score++;
    if (password.contains(RegExp(r'[A-Z]'))) score++;
    if (password.contains(RegExp(r'[0-9]'))) score++;
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) score++;
    return score == 0 && password.isNotEmpty ? 1 : score;
  }

  String _getLabel(int score) {
    if (password.isEmpty) return '';
    switch (score) {
      case 1:
        return 'Débil';
      case 2:
        return 'Regular';
      case 3:
        return 'Buena';
      case 4:
        return 'Fuerte';
      default:
        return 'Demasiado corta';
    }
  }

  Color _getBarColor(int index, int score, SafeRentColors colors) {
    if (index >= score) return colors.rose200;
    switch (score) {
      case 1:
        return colors.rose500;
      case 2:
        return colors.rose700;
      case 3:
        return colors.rose900;
      case 4:
        return colors.darkMaroon;
      default:
        return colors.rose200;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final score = _calculateScore();
    final label = _getLabel(score);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(4, (index) {
            return Expanded(
              child: Container(
                height: 4,
                margin: EdgeInsets.only(right: index < 3 ? 4 : 0),
                decoration: BoxDecoration(
                  color: _getBarColor(index, score, colors),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            );
          }),
        ),
        if (password.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(label, style: TextStyle(color: colors.textMuted, fontSize: 12)),
        ],
      ],
    );
  }
}
