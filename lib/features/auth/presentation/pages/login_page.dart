import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/theme/saferent_colors.dart';
import '../../../../core/utils/error_handler.dart';
import '../providers/auth_providers.dart';
import '../widgets/auth_primary_button.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/social_divider.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSignIn() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor llena todos los campos')),
      );
      return;
    }

    await ref.read(authProvider.notifier).signIn(email, password);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final authState = ref.watch(authProvider);

    ref.listen(authProvider, (previous, next) {
      if (next is AsyncError) {
        // Se oculta teclado
        FocusScope.of(context).unfocus();
        
        final failure = next.error as AppFailure;
        final msg = UIErrorHandler.getMessage(failure);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(msg, style: const TextStyle(color: Colors.white)),
            backgroundColor: colors.error,
          ),
        );
      } else if (previous is AsyncLoading && next is AsyncData && next.value != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('¡Bienvenido de vuelta!', style: TextStyle(color: Colors.white)),
            backgroundColor: colors.success,
          ),
        );
      }
    });

    const String svgLogo = '''
<svg width="56" height="56" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M12 3L4 9v12h16V9l-8-6z" stroke="#400F0F" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M12 14c-1.1 0-2-.9-2-2s.9-2 2-2 2 .9 2 2-.9 2-2 2zm0 0v4" stroke="#400F0F" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

    return Scaffold(
      backgroundColor: colors.rose100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 48),
              SvgPicture.string(svgLogo, width: 56, height: 56),
              const SizedBox(height: 24),
              Text(
                'Bienvenido de vuelta',
                style: textTheme.displaySmall?.copyWith(
                  color: colors.darkMaroon,
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Inicia sesión en tu cuenta',
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.rose700,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              AuthTextField(
                label: 'Correo electrónico',
                hint: 'ejemplo@correo.com',
                controller: _emailController,
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              AuthTextField(
                label: 'Contraseña',
                hint: '••••••••',
                controller: _passwordController,
                prefixIcon: Icons.lock_outlined,
                isPassword: true,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _onSignIn(),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => context.push('/forgot-password'),
                  child: Text(
                    '¿Olvidaste tu contraseña?',
                    style: TextStyle(color: colors.darkMaroon),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              AuthPrimaryButton(
                label: 'Iniciar sesión',
                isLoading: authState.isLoading,
                onPressed: _onSignIn,
              ),
              const SizedBox(height: 24),
              const SocialDivider(),
              const SizedBox(height: 24),
              TextButton(
                onPressed: () => context.push('/register'),
                child: RichText(
                  text: TextSpan(
                    text: '¿No tienes cuenta? ',
                    style: TextStyle(color: colors.textMuted),
                    children: [
                      TextSpan(
                        text: 'Regístrate',
                        style: TextStyle(
                          color: colors.darkMaroon,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
