import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:saferent/core/theme/saferent_colors.dart';
import 'package:saferent/shared/widgets/user_avatar_widget.dart';
import 'package:saferent/shared/widgets/star_rating_widget.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../providers/profile_providers.dart';

class ProfilePage extends ConsumerWidget {
  final String? userId;

  const ProfilePage({super.key, this.userId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final currentUserId = Supabase.instance.client.auth.currentUser?.id;
    final targetUserId = userId ?? currentUserId;

    if (targetUserId == null) {
      return const Center(child: Text('Usuario no autenticado'));
    }

    final profileAsync = ref.watch(profileDetailProvider(targetUserId));
    final isOwnProfile = currentUserId == targetUserId;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(isOwnProfile ? 'Mi Perfil' : 'Perfil'),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          if (isOwnProfile)
            IconButton(
              icon: Icon(Icons.edit_outlined, color: colors.darkMaroon),
              onPressed: () {
                // Navigate to edit profile
              },
            ),
        ],
      ),
      body: profileAsync.when(
        data: (profile) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                UserAvatarWidget(
                  avatarUrl: profile.avatarUrl,
                  fullName: profile.fullName,
                  size: 100,
                ),
                const SizedBox(height: 16),
                Text(
                  profile.fullName ?? 'Usuario',
                  style: const TextStyle(
                    fontFamily: 'PlayfairDisplay',
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '@${profile.username ?? 'usuario'}',
                  style: TextStyle(color: colors.textMuted),
                ),
                const SizedBox(height: 16),
                if (profile.bio != null && profile.bio!.isNotEmpty) ...[
                  Text(
                    profile.bio!,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: colors.textMuted),
                  ),
                  const SizedBox(height: 16),
                ],
                const StarRatingWidget.display(4.8, count: 24),
                const SizedBox(height: 32),
                
                // Stats Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatColumn('12', 'Publicaciones', colors),
                    Container(height: 40, width: 1, color: colors.divider),
                    _buildStatColumn('45', 'Rentas', colors),
                    Container(height: 40, width: 1, color: colors.divider),
                    _buildStatColumn('4.8', 'Rating', colors),
                  ],
                ),
                const SizedBox(height: 32),

                if (!isOwnProfile)
                   SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Start conversation
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colors.darkMaroon,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Contactar'),
                    ),
                  ),

                if (isOwnProfile) ...[
                  const SizedBox(height: 48),
                  TextButton(
                    onPressed: () async {
                      await Supabase.instance.client.auth.signOut();
                      if (context.mounted) context.go('/login');
                    },
                    child: Text('Cerrar sesión', style: TextStyle(color: colors.rose600)),
                  ),
                ]
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err', style: TextStyle(color: colors.error))),
      ),
    );
  }

  Widget _buildStatColumn(String value, String label, SafeRentColors colors) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: colors.darkMaroon,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: colors.textMuted,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
