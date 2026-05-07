import 'package:fpdart/fpdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remoteDatasource;

  AuthRepositoryImpl(this.remoteDatasource);

  @override
  Future<Either<AppFailure, UserEntity>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final userModel = await remoteDatasource.signIn(
        email: email,
        password: password,
      );
      return Right(userModel.toEntity());
    } on AuthException catch (e) {
      return Left(AppFailure.auth(e.message));
    } on PostgrestException catch (e) {
      return Left(AppFailure.server(e.message));
    } catch (e) {
      return Left(AppFailure.unexpected(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, UserEntity>> signUp({
    required String email,
    required String password,
    required String fullName,
    required String username,
  }) async {
    try {
      final userModel = await remoteDatasource.signUp(
        email: email,
        password: password,
        fullName: fullName,
        username: username,
      );
      return Right(userModel.toEntity());
    } on AuthException catch (e) {
      return Left(AppFailure.auth(e.message));
    } on PostgrestException catch (e) {
      return Left(AppFailure.server(e.message));
    } catch (e) {
      return Left(AppFailure.unexpected(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, Unit>> signOut() async {
    try {
      await remoteDatasource.signOut();
      return const Right(unit);
    } on AuthException catch (e) {
      return Left(AppFailure.auth(e.message));
    } on PostgrestException catch (e) {
      return Left(AppFailure.server(e.message));
    } catch (e) {
      return Left(AppFailure.unexpected(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, Unit>> resetPassword(String email) async {
    try {
      await remoteDatasource.resetPassword(email);
      return const Right(unit);
    } on AuthException catch (e) {
      return Left(AppFailure.auth(e.message));
    } on PostgrestException catch (e) {
      return Left(AppFailure.server(e.message));
    } catch (e) {
      return Left(AppFailure.unexpected(e.toString()));
    }
  }

  @override
  Either<AppFailure, UserEntity?> getCurrentUser() {
    try {
      final userModel = remoteDatasource.getCurrentUser();
      return Right(userModel?.toEntity());
    } catch (e) {
      return Left(AppFailure.unexpected(e.toString()));
    }
  }

  @override
  Stream<UserEntity?> authStateChanges() {
    return remoteDatasource.authStateChanges().map(
      (model) => model?.toEntity(),
    );
  }
}
