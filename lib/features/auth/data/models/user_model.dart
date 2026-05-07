// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user_entity.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    required String id,
    String? email,
    @JsonKey(name: 'full_name') String? fullName,
    String? username,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    String? bio,
    @Default(0.0) @JsonKey(name: 'rating') double rating,
    @Default(false) @JsonKey(name: 'is_verified') bool isVerified,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      email: email,
      fullName: fullName,
      username: username,
      avatarUrl: avatarUrl,
      bio: bio,
      rating: rating,
      isVerified: isVerified,
      createdAt: createdAt,
    );
  }
}
