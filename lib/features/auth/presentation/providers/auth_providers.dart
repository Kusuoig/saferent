import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/errors/failures.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/reset_password_usecase.dart';
import '../../domain/usecases/sign_in_usecase.dart';
import '../../domain/usecases/sign_out_usecase.dart';
import '../../domain/usecases/sign_up_usecase.dart';

part 'auth_providers.g.dart';

@riverpod
AuthRemoteDatasource authRemoteDatasource(Ref ref) {
  return AuthRemoteDatasourceImpl(Supabase.instance.client);
}

@riverpod
AuthRepository authRepository(Ref ref) {
  final remoteDataSource = ref.watch(authRemoteDatasourceProvider);
  return AuthRepositoryImpl(remoteDataSource);
}

@riverpod
Stream<UserEntity?> authState(Ref ref) {
  final repository = ref.watch(authRepositoryProvider);
  return repository.authStateChanges();
}

@riverpod
class AuthNotifier extends _$AuthNotifier {
  late final SignInUseCase _signInUseCase;
  late final SignUpUseCase _signUpUseCase;
  late final SignOutUseCase _signOutUseCase;
  late final ResetPasswordUseCase _resetPasswordUseCase;
  late final GetCurrentUserUseCase _getCurrentUserUseCase;

  @override
  FutureOr<UserEntity?> build() {
    final repository = ref.watch(authRepositoryProvider);
    _signInUseCase = SignInUseCase(repository);
    _signUpUseCase = SignUpUseCase(repository);
    _signOutUseCase = SignOutUseCase(repository);
    _resetPasswordUseCase = ResetPasswordUseCase(repository);
    _getCurrentUserUseCase = GetCurrentUserUseCase(repository);

    final currentUserEither = _getCurrentUserUseCase();
    return currentUserEither.fold((failure) => null, (user) => user);
  }

  Future<void> signIn(String email, String password) async {
    state = const AsyncLoading();
    final result = await _signInUseCase(email: email, password: password);
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (user) => AsyncData(user),
    );
  }

  Future<void> signUp(
    String email,
    String password,
    String fullName,
    String username,
  ) async {
    state = const AsyncLoading();
    final result = await _signUpUseCase(
      email: email,
      password: password,
      fullName: fullName,
      username: username,
    );
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (user) => AsyncData(user),
    );
  }

  Future<void> signOut() async {
    state = const AsyncLoading();
    final result = await _signOutUseCase();
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (_) => const AsyncData(null),
    );
  }

  Future<Either<AppFailure, Unit>> resetPassword(String email) async {
    return await _resetPasswordUseCase(email);
  }
}
