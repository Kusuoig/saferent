import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import 'package:saferent/features/auth/domain/entities/user_entity.dart';
import 'dart:io';

class UpdateProfileParams {
  final String? fullName;
  final String? username;
  final String? bio;

  UpdateProfileParams({this.fullName, this.username, this.bio});
}

abstract class ProfileRepository {
  Future<Either<AppFailure, UserEntity>> getProfile(String userId);
  Future<Either<AppFailure, UserEntity>> updateProfile(UpdateProfileParams params);
  Future<Either<AppFailure, String>> uploadAvatar(File image);
}
