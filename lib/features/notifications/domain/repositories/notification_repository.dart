import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../entities/notification_entity.dart';

abstract class NotificationRepository {
  Future<Either<AppFailure, List<NotificationEntity>>> getNotifications();
  Future<Either<AppFailure, Unit>> markAsRead(String id);
  Future<Either<AppFailure, Unit>> markAllAsRead();
}
