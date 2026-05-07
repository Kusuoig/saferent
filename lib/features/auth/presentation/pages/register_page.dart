import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/theme/saferent_colors.dart';
import '../../../../core/utils/error_handler.dart';
import '../providers/auth_providers.dart';
import '../widgets/auth_primary_button.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/password_strength_indicator.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _fullNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _acceptedTerms = false;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSignUp() async {
    final fullName = _fullNameController.text.trim();
    final username = _usernameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (fullName.isEmpty ||
        username.isEmpty ||
        email.isEmpty ||
        password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor llena todos los campos')),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Las contraseñas no coinciden')),
      );
      return;
    }

    if (!_acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes aceptar los términos y condiciones'),
        ),
      );
      return;
    }

    await ref
        .read(authProvider.notifier)
        .signUp(email, password, fullName, username);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final authState = ref.watch(authProvider);

    ref.listen(authProvider, (previous, next) {
      if (next is AsyncError) {
        // Se oculta teclado al dar click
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
        // El registro fue exitoso a nivel de código
        final session = Supabase.instance.client.auth.currentSession;
        if (session == null) {
          // Requires email confirmation
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text(
                '¡Registro exitoso! Por favor verifica tu correo para activar tu cuenta.',
                style: TextStyle(color: Colors.white),
              ),
              backgroundColor: colors.success,
              duration: const Duration(seconds: 4),
            ),
          );
          // Opcional: Redirigir al usuario al login
          if (mounted) context.go('/login');
        } else {
          // El inicio de sesión fue automático
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('¡Cuenta creada con éxito!', style: TextStyle(color: Colors.white)),
              backgroundColor: colors.success,
            ),
          );
          // GoRouter redireccionará a /home automáticamente
        }
      }
    });

    return Scaffold(
      backgroundColor: colors.rose100,
      appBar: AppBar(leading: BackButton(color: colors.darkMaroon)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Crear cuenta',
                style: textTheme.displaySmall?.copyWith(
                  color: colors.darkMaroon,
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Únete a SafeRent y renta con confianza',
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.rose700,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 32),
              AuthTextField(
                label: 'Nombre completo',
                hint: 'Juan Pérez',
                controller: _fullNameController,
                prefixIcon: Icons.person_outline,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              AuthTextField(
                label: 'Nombre de usuario',
                hint: 'juanperez99',
                controller: _usernameController,
                prefixIcon: Icons.alternate_email,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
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
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 8),
              PasswordStrengthIndicator(password: _passwordController.text),
              const SizedBox(height: 16),
              AuthTextField(
                label: 'Confirmar contraseña',
                hint: '••••••••',
                controller: _confirmPasswordController,
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _onSignUp(),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Checkbox(
                    value: _acceptedTerms,
                    activeColor: colors.darkMaroon,
                    onChanged: (value) {
                      setState(() {
                        _acceptedTerms = value ?? false;
                      });
                    },
                  ),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        text: 'Al registrarte aceptas los ',
                        style: TextStyle(color: colors.textMuted, fontSize: 13),
                        children: [
                          TextSpan(
                            text: 'Términos y condiciones',
                            style: TextStyle(
                              color: colors.darkMaroon,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              AuthPrimaryButton(
                label: 'Crear cuenta',
                isLoading: authState.isLoading,
                onPressed: _onSignUp,
              ),
              const SizedBox(height: 24),
              Center(
                child: TextButton(
                  onPressed: () => context.pop(),
                  child: RichText(
                    text: TextSpan(
                      text: '¿Ya tienes cuenta? ',
                      style: TextStyle(color: colors.textMuted),
                      children: [
                        TextSpan(
                          text: 'Inicia sesión',
                          style: TextStyle(
                            color: colors.darkMaroon,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
