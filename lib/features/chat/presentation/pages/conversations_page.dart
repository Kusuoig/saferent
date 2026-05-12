import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:saferent/core/theme/saferent_colors.dart';
import 'package:saferent/shared/widgets/empty_state_widget.dart';
import 'package:saferent/shared/widgets/user_avatar_widget.dart';
import '../providers/chat_providers.dart';

class ConversationsPage extends ConsumerWidget {
  const ConversationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final conversationsState = ref.watch(conversationsProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Mensajes'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: conversationsState.when(
        data: (conversations) {
          if (conversations.isEmpty) {
            return const EmptyStateWidget(
              icon: Icons.chat_bubble_outline,
              title: 'Sin conversaciones',
              subtitle: 'Contacta a un vendedor desde una publicación para empezar a chatear.',
            );
          }

          return ListView.separated(
            itemCount: conversations.length,
            separatorBuilder: (context, index) => Divider(color: colors.divider, height: 1),
            itemBuilder: (context, index) {
              final conv = conversations[index];
              final otherUser = conv.otherParticipant;
              final unread = conv.unreadCount > 0;

              return ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                onTap: () => context.push('/chat/${conv.id}'),
                leading: UserAvatarWidget(
                  avatarUrl: otherUser?.avatarUrl,
                  fullName: otherUser?.fullName ?? 'Usuario',
                  size: 48,
                ),
                title: Text(
                  otherUser?.fullName ?? 'Usuario',
                  style: TextStyle(
                    fontWeight: unread ? FontWeight.bold : FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  conv.lastMessage?.content ?? 'Inicia la conversación',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: unread ? colors.darkMaroon : colors.textMuted,
                    fontWeight: unread ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _formatDate(conv.lastMessageAt),
                      style: TextStyle(color: colors.textMuted, fontSize: 12),
                    ),
                    if (unread) ...[
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: colors.darkMaroon,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          conv.unreadCount.toString(),
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ],
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err', style: TextStyle(color: colors.error))),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        return 'hace ${difference.inMinutes}m';
      }
      return 'hace ${difference.inHours}h';
    } else if (difference.inDays == 1) {
      return 'Ayer';
    }
    return '${date.day}/${date.month}';
  }
}
