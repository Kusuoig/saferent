import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:saferent/core/theme/saferent_colors.dart';

class UserAvatarWidget extends StatelessWidget {
  final String? avatarUrl;
  final String? fullName;
  final double size;
  final VoidCallback? onTap;

  const UserAvatarWidget({
    super.key,
    this.avatarUrl,
    this.fullName,
    this.size = 40,
    this.onTap,
  });

  String _getInitials() {
    if (fullName == null || fullName!.trim().isEmpty) return '';
    final parts = fullName!.trim().split(' ');
    if (parts.length > 1) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return fullName!.substring(0, fullName!.length > 1 ? 2 : 1).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final radius = size / 2;

    Widget child;
    if (avatarUrl != null && avatarUrl!.isNotEmpty) {
      child = CachedNetworkImage(
        imageUrl: avatarUrl!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          color: colors.rose200,
          child: const Center(child: CircularProgressIndicator()),
        ),
        errorWidget: (context, url, error) => _buildInitials(colors),
      );
    } else {
      child = _buildInitials(colors);
    }

    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: SizedBox(
          width: size,
          height: size,
          child: child,
        ),
      ),
    );
  }

  Widget _buildInitials(SafeRentColors colors) {
    final initials = _getInitials();
    return Container(
      color: colors.rose300,
      width: size,
      height: size,
      alignment: Alignment.center,
      child: initials.isNotEmpty
          ? Text(
              initials,
              style: TextStyle(
                color: colors.darkMaroon,
                fontWeight: FontWeight.bold,
                fontSize: size * 0.4,
              ),
            )
          : Icon(
              Icons.person,
              color: colors.darkMaroon,
              size: size * 0.6,
            ),
    );
  }
}
