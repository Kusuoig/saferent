import 'dart:io';
import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import 'package:saferent/features/auth/domain/entities/user_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<AppFailure, UserEntity>> getProfile(String userId) async {
    try {
      final model = await remoteDataSource.getProfile(userId);
      return Right(model.toEntity());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, UserEntity>> updateProfile(UpdateProfileParams params) async {
    try {
      final model = await remoteDataSource.updateProfile(params);
      return Right(model.toEntity());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, String>> uploadAvatar(File image) async {
    try {
      final url = await remoteDataSource.uploadAvatar(image);
      return Right(url);
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }
}
