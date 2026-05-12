import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/saferent_colors.dart';
import '../providers/auth_providers.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  bool _animationDone = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();

    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        setState(() {
          _animationDone = true;
        });
        _navigateIfReady();
      }
    });
  }

  void _navigateIfReady() {
    if (!_animationDone) return;
    final authState = ref.read(authStateProvider);
    if (authState.isLoading) return;
    
    if (authState.hasValue && authState.value != null) {
      context.go('/home/explore');
    } else {
      context.go('/login');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authStateProvider, (previous, next) {
      if (!next.isLoading) {
        _navigateIfReady();
      }
    });

    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final textTheme = Theme.of(context).textTheme;

    const String svgLogo = '''
<svg width="80" height="80" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M12 3L4 9v12h16V9l-8-6z" stroke="#400F0F" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M12 14c-1.1 0-2-.9-2-2s.9-2 2-2 2 .9 2 2-.9 2-2 2zm0 0v4" stroke="#400F0F" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

    return Scaffold(
      backgroundColor: colors.rose100,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.string(svgLogo, width: 80, height: 80),
                const SizedBox(height: 16),
                Text(
                  'SafeRent',
                  style: textTheme.displayMedium?.copyWith(
                    color: colors.darkMaroon,
                    fontWeight: FontWeight.bold,
                    fontSize: 36,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Renta con confianza',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.rose700,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
