import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/saferent_colors.dart';
import '../../../../core/utils/error_handler.dart';
import '../providers/auth_providers.dart';
import '../widgets/auth_primary_button.dart';
import '../widgets/auth_text_field.dart';

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _emailController = TextEditingController();
  final ValueNotifier<bool> _emailSent = ValueNotifier<bool>(false);
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _emailSent.dispose();
    super.dispose();
  }

  void _onSendInstructions() async {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingresa tu correo electrónico')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final result = await ref
        .read(authProvider.notifier)
        .resetPassword(email);

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
      result.fold(
        (failure) {
          final msg = UIErrorHandler.getMessage(failure);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(msg, style: const TextStyle(color: Colors.white)),
              backgroundColor: Theme.of(context).extension<SafeRentColors>()!.error,
            ),
          );
        },
        (_) {
          _emailSent.value = true;
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.rose100,
      appBar: AppBar(leading: BackButton(color: colors.darkMaroon)),
      body: SafeArea(
        child: ValueListenableBuilder<bool>(
          valueListenable: _emailSent,
          builder: (context, sent, child) {
            if (sent) {
              return _buildSuccessState(context, colors, textTheme);
            }
            return _buildFormState(context, colors, textTheme);
          },
        ),
      ),
    );
  }

  Widget _buildFormState(
    BuildContext context,
    SafeRentColors colors,
    TextTheme textTheme,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          Text(
            '¿Olvidaste tu contraseña?',
            style: textTheme.displaySmall?.copyWith(
              color: colors.darkMaroon,
              fontWeight: FontWeight.bold,
              fontSize: 26,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Ingresa el correo electrónico asociado a tu cuenta y te enviaremos instrucciones para restablecerla.',
            style: textTheme.bodyMedium?.copyWith(
              color: colors.textMuted,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 32),
          AuthTextField(
            label: 'Correo electrónico',
            hint: 'ejemplo@correo.com',
            controller: _emailController,
            prefixIcon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _onSendInstructions(),
          ),
          const SizedBox(height: 32),
          AuthPrimaryButton(
            label: 'Enviar instrucciones',
            isLoading: _isLoading,
            onPressed: _onSendInstructions,
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessState(
    BuildContext context,
    SafeRentColors colors,
    TextTheme textTheme,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 600),
            curve: Curves.elasticOut,
            builder: (context, value, child) {
              return Transform.scale(
                scale: value,
                child: Opacity(
                  opacity: value,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colors.rose600.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.check_circle_outline,
                      color: colors.rose600,
                      size: 80,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 32),
          Text(
            'Revisa tu correo',
            style: textTheme.displaySmall?.copyWith(
              color: colors.darkMaroon,
              fontWeight: FontWeight.bold,
              fontSize: 26,
            ),
          ),
          const SizedBox(height: 12),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: textTheme.bodyMedium?.copyWith(
                color: colors.textMuted,
                height: 1.5,
              ),
              children: [
                const TextSpan(text: 'Enviamos instrucciones a\n'),
                TextSpan(
                  text: _emailController.text,
                  style: TextStyle(
                    color: colors.darkMaroon,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 48),
          AuthPrimaryButton(
            label: 'Volver al inicio',
            onPressed: () => context.go('/login'),
          ),
        ],
      ),
    );
  }
}
