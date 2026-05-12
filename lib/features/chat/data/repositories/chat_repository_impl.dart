import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../../domain/entities/conversation_entity.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_remote_datasource.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remoteDataSource;

  ChatRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<AppFailure, List<ConversationEntity>>> getConversations() async {
    try {
      final models = await remoteDataSource.getConversations();
      return Right(models.map((e) => e.toEntity()).toList());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, ConversationEntity>> getOrCreateConversation(String otherUserId, String listingId) async {
    try {
      final model = await remoteDataSource.getOrCreateConversation(otherUserId, listingId);
      return Right(model.toEntity());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Stream<List<MessageEntity>> getMessages(String conversationId) {
    return remoteDataSource.getMessages(conversationId).map((list) => list.map((e) => e.toEntity()).toList());
  }

  @override
  Future<Either<AppFailure, MessageEntity>> sendMessage(String conversationId, String content) async {
    try {
      final model = await remoteDataSource.sendMessage(conversationId, content);
      return Right(model.toEntity());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, Unit>> markAsRead(String conversationId) async {
    try {
      await remoteDataSource.markAsRead(conversationId);
      return const Right(unit);
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }
}
