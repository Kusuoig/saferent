import 'dart:async';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:saferent/core/errors/failures.dart';
import '../models/conversation_model.dart';

abstract class ChatRemoteDataSource {
  Future<List<ConversationModel>> getConversations();
  Future<ConversationModel> getOrCreateConversation(String otherUserId, String listingId);
  Stream<List<MessageModel>> getMessages(String conversationId);
  Future<MessageModel> sendMessage(String conversationId, String content);
  Future<void> markAsRead(String conversationId);
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final SupabaseClient supabase;

  ChatRemoteDataSourceImpl({required this.supabase});

  @override
  Future<List<ConversationModel>> getConversations() async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      // Simple fetch for now. A complex RPC is usually needed to correctly join the "other" participant.
      // Assuming a view or basic logic handled here.
      final response = await supabase
          .from('conversations')
          .select('*, listings(*, listing_images(*))')
          .or('participant_1.eq.$userId,participant_2.eq.$userId')
          .order('last_message_at', ascending: false);

      return (response as List).map((e) => ConversationModel.fromSupabase(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<ConversationModel> getOrCreateConversation(String otherUserId, String listingId) async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      final response = await supabase
          .from('conversations')
          .select('*, listings(*)')
          .eq('listing_id', listingId)
          .or('participant_1.eq.$userId,participant_2.eq.$userId')
          .maybeSingle();

      if (response != null) {
        return ConversationModel.fromSupabase(response);
      }

      final newConv = await supabase.from('conversations').insert({
        'listing_id': listingId,
        'participant_1': userId,
        'participant_2': otherUserId,
        'last_message_at': DateTime.now().toIso8601String(),
      }).select().single();

      return ConversationModel.fromSupabase(newConv);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Stream<List<MessageModel>> getMessages(String conversationId) {
    // Initial fetch + stream combined
    final controller = StreamController<List<MessageModel>>();
    List<MessageModel> currentMessages = [];

    // 1. Initial fetch
    supabase
        .from('messages')
        .select()
        .eq('conversation_id', conversationId)
        .order('created_at', ascending: false)
        .then((response) {
      currentMessages = (response as List).map((e) => MessageModel.fromJson(e)).toList();
      controller.add(currentMessages);
    }).catchError((e) {
      controller.addError(e);
    });

    // 2. Realtime listener
    final channel = supabase.channel('messages:$conversationId');
    channel.onPostgresChanges(
      event: PostgresChangeEvent.insert,
      schema: 'public',
      table: 'messages',
      filter: PostgresChangeFilter(type: PostgresChangeFilterType.eq, column: 'conversation_id', value: conversationId),
      callback: (payload) {
        final newMessage = MessageModel.fromJson(payload.newRecord);
        currentMessages = [newMessage, ...currentMessages];
        controller.add(currentMessages);
      },
    ).subscribe();

    controller.onCancel = () {
      channel.unsubscribe();
    };

    return controller.stream;
  }

  @override
  Future<MessageModel> sendMessage(String conversationId, String content) async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      final msgResponse = await supabase.from('messages').insert({
        'conversation_id': conversationId,
        'sender_id': userId,
        'content': content,
        'is_read': false,
      }).select().single();

      // Update conversation last_message_at
      await supabase.from('conversations').update({
        'last_message_at': DateTime.now().toIso8601String(),
      }).eq('id', conversationId);

      return MessageModel.fromJson(msgResponse);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<void> markAsRead(String conversationId) async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      await supabase
          .from('messages')
          .update({'is_read': true})
          .eq('conversation_id', conversationId)
          .neq('sender_id', userId);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }
}
