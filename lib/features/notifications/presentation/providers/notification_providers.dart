import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';
import '../../data/datasources/notification_remote_datasource.dart';
import '../../data/repositories/notification_repository_impl.dart';

part 'notification_providers.g.dart';

@riverpod
NotificationRepository notificationRepository(Ref ref) {
  final supabase = Supabase.instance.client;
  final remoteDataSource = NotificationRemoteDataSourceImpl(supabase: supabase);
  return NotificationRepositoryImpl(remoteDataSource: remoteDataSource);
}

@riverpod
class NotificationsNotifier extends _$NotificationsNotifier {
  @override
  FutureOr<List<NotificationEntity>> build() async {
    return _fetchNotifications();
  }

  Future<List<NotificationEntity>> _fetchNotifications() async {
    final repository = ref.read(notificationRepositoryProvider);
    final result = await repository.getNotifications();
    return result.fold(
      (failure) => throw Exception(failure.message),
      (notifications) => notifications,
    );
  }

  Future<void> markAsRead(String id) async {
    final repository = ref.read(notificationRepositoryProvider);
    await repository.markAsRead(id);
    
    // Optimistic update
    final currentList = state.value ?? [];
    state = AsyncValue.data(
      currentList.map((n) => n.id == id ? n.copyWith(isRead: true) : n).toList(),
    );
  }

  Future<void> markAllAsRead() async {
    final repository = ref.read(notificationRepositoryProvider);
    await repository.markAllAsRead();
    
    // Optimistic update
    final currentList = state.value ?? [];
    state = AsyncValue.data(
      currentList.map((n) => n.copyWith(isRead: true)).toList(),
    );
  }
}
