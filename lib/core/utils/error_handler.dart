import '../errors/failures.dart';

class UIErrorHandler {
  static String getMessage(AppFailure failure) {
    return switch (failure) {
      NetworkFailure _ => 'Error de conexión: Revisa tu internet e intenta de nuevo.',
      AuthFailure f => _translateAuthMessage(f.message),
      ServerFailure _ => 'Ocurrió un problema en el servidor. Intenta más tarde.',
      UnexpectedFailure f => 'Error inesperado: ${f.message}',
    };
  }

  static String _translateAuthMessage(String message) {
    final msg = message.toLowerCase();
    
    if (msg.contains('rate limit')) {
      return 'Demasiados intentos. Por favor espera unos minutos.';
    }
    if (msg.contains('invalid login credentials')) {
      return 'Correo electrónico o contraseña incorrectos.';
    }
    if (msg.contains('already registered') || msg.contains('unique constraint')) {
      return 'Este correo o usuario ya se encuentra registrado.';
    }
    if (msg.contains('password should be')) {
      return 'La contraseña es muy débil. Usa al menos 8 caracteres.';
    }
    if (msg.contains('not found') || msg.contains('user not found')) {
      return 'Usuario no encontrado.';
    }
    
    return 'Error de autenticación: $message';
  }
}
