import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:saferent/core/theme/saferent_colors.dart';

class HomeShellPage extends ConsumerWidget {
  final Widget child;

  const HomeShellPage({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    
    // We would watch unread messages count here
    // final unreadCount = ref.watch(unreadMessagesCountProvider);
    final unreadCount = 0; // Stub for now

    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: colors.darkMaroon,
        unselectedItemColor: colors.rose700,
        elevation: 8,
        currentIndex: _calculateSelectedIndex(context),
        onTap: (index) => _onItemTapped(index, context),
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            activeIcon: Icon(Icons.explore),
            label: 'Explorar',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            activeIcon: Icon(Icons.favorite),
            label: 'Favoritos',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long),
            label: 'Mis Rentas',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: unreadCount > 0,
              label: Text(unreadCount.toString()),
              backgroundColor: colors.darkMaroon,
              child: const Icon(Icons.chat_bubble_outline),
            ),
            activeIcon: Badge(
              isLabelVisible: unreadCount > 0,
              label: Text(unreadCount.toString()),
              backgroundColor: colors.darkMaroon,
              child: const Icon(Icons.chat_bubble),
            ),
            label: 'Mensajes',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/home/explore')) return 0;
    if (location.startsWith('/home/favorites')) return 1;
    if (location.startsWith('/home/my-rentals')) return 2;
    if (location.startsWith('/home/chat')) return 3;
    if (location.startsWith('/home/profile')) return 4;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/home/explore');
        break;
      case 1:
        context.go('/home/favorites');
        break;
      case 2:
        context.go('/home/my-rentals');
        break;
      case 3:
        context.go('/home/chat');
        break;
      case 4:
        context.go('/home/profile');
        break;
    }
  }
}
