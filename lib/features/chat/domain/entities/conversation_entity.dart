import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:saferent/features/auth/domain/entities/user_entity.dart';
import 'package:saferent/features/listings/domain/entities/listing_entity.dart';
import 'message_entity.dart';

part 'conversation_entity.freezed.dart';

@freezed
abstract class ConversationEntity with _$ConversationEntity {
  const factory ConversationEntity({
    required String id,
    required String listingId,
    required String participant1,
    required String participant2,
    required DateTime lastMessageAt,
    ListingEntity? listing,
    UserEntity? otherParticipant,
    MessageEntity? lastMessage,
    @Default(0) int unreadCount,
  }) = _ConversationEntity;
}
