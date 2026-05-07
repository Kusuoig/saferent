import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class SignUpUseCase {
  final AuthRepository repository;

  SignUpUseCase(this.repository);

  Future<Either<AppFailure, UserEntity>> call({
    required String email,
    required String password,
    required String fullName,
    required String username,
  }) {
    return repository.signUp(
      email: email,
      password: password,
      fullName: fullName,
      username: username,
    );
  }
}
