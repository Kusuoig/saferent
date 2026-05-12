import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/auth/presentation/providers/auth_providers.dart';

import '../../features/home/presentation/pages/home_shell_page.dart';
import '../../features/listings/presentation/pages/explore_page.dart';
import '../../features/favorites/presentation/pages/favorites_page.dart';
import '../../features/rentals/presentation/pages/my_rentals_page.dart';
import '../../features/chat/presentation/pages/conversations_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/listings/presentation/pages/create_listing_page.dart';
import '../../features/listings/presentation/pages/listing_detail_page.dart';
import '../../features/chat/presentation/pages/chat_room_page.dart';
import '../../features/rentals/presentation/pages/rental_detail_page.dart';
import '../../features/rentals/presentation/pages/payment_page.dart';
import '../../features/notifications/presentation/pages/notifications_page.dart';
import '../../features/reviews/presentation/pages/leave_review_page.dart';

part 'app_router.g.dart';

class RouterNotifier extends ChangeNotifier {
  final Ref _ref;

  RouterNotifier(this._ref) {
    _ref.listen(
      authStateProvider,
      (_, _) => notifyListeners(),
    );
  }

  String? redirect(BuildContext context, GoRouterState state) {
    final authState = _ref.read(authStateProvider);

    if (authState.isLoading) {
      return null;
    }

    final isAuth = authState.hasValue && authState.value != null;
    final isSplash = state.matchedLocation == '/splash';
    final isAuthRoute =
        state.matchedLocation == '/login' ||
        state.matchedLocation == '/register' ||
        state.matchedLocation == '/forgot-password' ||
        isSplash;

    // Removemos la redirección automática desde el Splash para permitir que termine la animación
    // El SplashPage se encargará de hacer push a la ruta correcta cuando termine.
    if (!isAuth && !isAuthRoute) {
      return '/login';
    }

    if (isAuth && isAuthRoute && !isSplash) {
      return '/home/explore';
    }

    return null;
  }
}

@riverpod
GoRouter appRouter(Ref ref) {
  final notifier = RouterNotifier(ref);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: notifier,
    redirect: notifier.redirect,
    routes: [
      GoRoute(path: '/splash', builder: (context, state) => const SplashPage()),
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      ShellRoute(
        builder: (context, state, child) => HomeShellPage(child: child),
        routes: [
          GoRoute(
            path: '/home/explore',
            builder: (context, state) => const ExplorePage(),
          ),
          GoRoute(
            path: '/home/favorites',
            builder: (context, state) => const FavoritesPage(),
          ),
          GoRoute(
            path: '/home/my-rentals',
            builder: (context, state) => const MyRentalsPage(),
          ),
          GoRoute(
            path: '/home/chat',
            builder: (context, state) => const ConversationsPage(),
          ),
          GoRoute(
            path: '/home/profile',
            builder: (context, state) => const ProfilePage(),
          ),
        ],
      ),
      GoRoute(
        path: '/listings/create',
        builder: (context, state) => const CreateListingPage(),
      ),
      GoRoute(
        path: '/listings/:id',
        builder: (context, state) => ListingDetailPage(
          id: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/chat/:conversationId',
        builder: (context, state) => ChatRoomPage(
          conversationId: state.pathParameters['conversationId']!,
        ),
      ),
      GoRoute(
        path: '/rentals/:id',
        builder: (context, state) => RentalDetailPage(
          id: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/rentals/:id/payment',
        builder: (context, state) => PaymentPage(
          id: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/rentals/:id/review',
        builder: (context, state) => LeaveReviewPage(
          rentalId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsPage(),
      ),
    ],
  );
}
