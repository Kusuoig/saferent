import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:saferent/core/theme/saferent_colors.dart';
import 'package:saferent/shared/widgets/empty_state_widget.dart';
import '../providers/notification_providers.dart';

class NotificationsPage extends ConsumerWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final notificationsState = ref.watch(notificationsProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Notificaciones'),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          notificationsState.maybeWhen(
            data: (notifications) {
              final hasUnread = notifications.any((n) => !n.isRead);
              if (!hasUnread) return const SizedBox();
              
              return TextButton(
                onPressed: () {
                  ref.read(notificationsProvider.notifier).markAllAsRead();
                },
                child: Text('Marcar todo como leído', style: TextStyle(color: colors.darkMaroon)),
              );
            },
            orElse: () => const SizedBox(),
          ),
        ],
      ),
      body: notificationsState.when(
        data: (notifications) {
          if (notifications.isEmpty) {
            return const EmptyStateWidget(
              icon: Icons.notifications_off_outlined,
              title: 'Sin notificaciones',
              subtitle: 'No tienes notificaciones nuevas por el momento.',
            );
          }

          return ListView.separated(
            itemCount: notifications.length,
            separatorBuilder: (context, index) => Divider(color: colors.divider, height: 1),
            itemBuilder: (context, index) {
              final notification = notifications[index];
              
              IconData iconData;
              switch (notification.type) {
                case 'rental': iconData = Icons.receipt_long; break;
                case 'message': iconData = Icons.chat_bubble_outline; break;
                case 'review': iconData = Icons.star_border; break;
                case 'dispute': iconData = Icons.warning_amber_rounded; break;
                default: iconData = Icons.notifications_none;
              }

              return Container(
                color: notification.isRead ? Colors.transparent : colors.rose100.withValues(alpha: 0.5),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors.rose200,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(iconData, color: colors.darkMaroon),
                  ),
                  title: Text(
                    notification.title,
                    style: TextStyle(
                      fontWeight: notification.isRead ? FontWeight.normal : FontWeight.bold,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(
                        notification.body,
                        style: TextStyle(color: colors.textMuted),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatDate(notification.createdAt),
                        style: TextStyle(color: colors.textMuted, fontSize: 12),
                      ),
                    ],
                  ),
                  onTap: () {
                    if (!notification.isRead) {
                      ref.read(notificationsProvider.notifier).markAsRead(notification.id);
                    }
                    // Handle navigation based on type if needed
                  },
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
    return '${date.day}/${date.month}/${date.year}';
  }
}
