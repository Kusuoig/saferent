import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

@freezed
sealed class AppFailure with _$AppFailure {
  const factory AppFailure.network(String message) = NetworkFailure;
  const factory AppFailure.auth(String message) = AuthFailure;
  const factory AppFailure.server(String message) = ServerFailure;
  const factory AppFailure.unexpected(String message) = UnexpectedFailure;
}
