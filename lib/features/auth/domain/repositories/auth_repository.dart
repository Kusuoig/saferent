import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<AppFailure, UserEntity>> signIn({
    required String email,
    required String password,
  });

  Future<Either<AppFailure, UserEntity>> signUp({
    required String email,
    required String password,
    required String fullName,
    required String username,
  });

  Future<Either<AppFailure, Unit>> signOut();

  Future<Either<AppFailure, Unit>> resetPassword(String email);

  Either<AppFailure, UserEntity?> getCurrentUser();

  Stream<UserEntity?> authStateChanges();
}
