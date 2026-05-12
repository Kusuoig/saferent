import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/conversation_entity.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/chat_repository.dart';
import '../../data/datasources/chat_remote_datasource.dart';
import '../../data/repositories/chat_repository_impl.dart';

part 'chat_providers.g.dart';

@riverpod
ChatRepository chatRepository(Ref ref) {
  final supabase = Supabase.instance.client;
  final remoteDataSource = ChatRemoteDataSourceImpl(supabase: supabase);
  return ChatRepositoryImpl(remoteDataSource: remoteDataSource);
}

@riverpod
class ConversationsNotifier extends _$ConversationsNotifier {
  @override
  FutureOr<List<ConversationEntity>> build() async {
    final repository = ref.read(chatRepositoryProvider);
    final result = await repository.getConversations();
    return result.fold(
      (failure) => throw Exception(failure.message),
      (conversations) => conversations,
    );
  }
}

@riverpod
Stream<List<MessageEntity>> messagesStream(Ref ref, String conversationId) {
  final repository = ref.read(chatRepositoryProvider);
  // Mark as read when opening stream
  repository.markAsRead(conversationId);
  return repository.getMessages(conversationId);
}

@riverpod
class ChatNotifier extends _$ChatNotifier {
  @override
  FutureOr<void> build(String conversationId) {}

  Future<void> sendMessage(String content) async {
    final repository = ref.read(chatRepositoryProvider);
    final result = await repository.sendMessage(conversationId, content);
    
    if (result.isLeft()) {
      throw Exception(result.getLeft().toNullable()?.message);
    }
  }
}

@riverpod
int unreadMessagesCount(Ref ref) {
  final conversations = ref.watch(conversationsProvider).value ?? [];
  return conversations.fold(0, (sum, conv) => sum + conv.unreadCount);
}
