import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../entities/conversation_entity.dart';
import '../entities/message_entity.dart';

abstract class ChatRepository {
  Future<Either<AppFailure, List<ConversationEntity>>> getConversations();
  Future<Either<AppFailure, ConversationEntity>> getOrCreateConversation(String otherUserId, String listingId);
  Stream<List<MessageEntity>> getMessages(String conversationId);
  Future<Either<AppFailure, MessageEntity>> sendMessage(String conversationId, String content);
  Future<Either<AppFailure, Unit>> markAsRead(String conversationId);
}
