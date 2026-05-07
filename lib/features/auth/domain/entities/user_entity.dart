import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_entity.freezed.dart';

@freezed
abstract class UserEntity with _$UserEntity {
  const factory UserEntity({
    required String id,
    String? email,
    String? fullName,
    String? username,
    String? avatarUrl,
    String? bio,
    @Default(0.0) double rating,
    @Default(false) bool isVerified,
    DateTime? createdAt,
  }) = _UserEntity;
}
