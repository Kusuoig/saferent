import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:saferent/core/errors/failures.dart';
import '../models/notification_model.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications();
  Future<void> markAsRead(String id);
  Future<void> markAllAsRead();
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final SupabaseClient supabase;

  NotificationRemoteDataSourceImpl({required this.supabase});

  @override
  Future<List<NotificationModel>> getNotifications() async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      final response = await supabase
          .from('notifications')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      return (response as List).map((e) => NotificationModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await supabase.from('notifications').update({'is_read': true}).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<void> markAllAsRead() async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      await supabase
          .from('notifications')
          .update({'is_read': true})
          .eq('user_id', userId)
          .eq('is_read', false);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }
}
