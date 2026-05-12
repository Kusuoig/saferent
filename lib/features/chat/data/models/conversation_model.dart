import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:saferent/features/auth/data/models/user_model.dart';
import 'package:saferent/features/listings/data/models/listing_model.dart';
import '../../domain/entities/conversation_entity.dart';
import '../../domain/entities/message_entity.dart';

part 'conversation_model.freezed.dart';
part 'conversation_model.g.dart';

@freezed
abstract class MessageModel with _$MessageModel {
  const MessageModel._();

  const factory MessageModel({
    required String id,
    @JsonKey(name: 'conversation_id') required String conversationId,
    @JsonKey(name: 'sender_id') required String senderId,
    required String content,
    @JsonKey(name: 'is_read') required bool isRead,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _MessageModel;

  factory MessageModel.fromJson(Map<String, dynamic> json) => _$MessageModelFromJson(json);

  MessageEntity toEntity() => MessageEntity(
    id: id,
    conversationId: conversationId,
    senderId: senderId,
    content: content,
    isRead: isRead,
    createdAt: createdAt,
  );
}

@freezed
abstract class ConversationModel with _$ConversationModel {
  const ConversationModel._();

  const factory ConversationModel({
    required String id,
    @JsonKey(name: 'listing_id') required String listingId,
    @JsonKey(name: 'participant_1') required String participant1,
    @JsonKey(name: 'participant_2') required String participant2,
    @JsonKey(name: 'last_message_at') required DateTime lastMessageAt,
    @JsonKey(name: 'listings') ListingModel? listing,
    @JsonKey(name: 'other_participant') UserModel? otherParticipant,
    @JsonKey(name: 'last_message') MessageModel? lastMessage,
    @JsonKey(name: 'unread_count') @Default(0) int unreadCount,
  }) = _ConversationModel;

  factory ConversationModel.fromJson(Map<String, dynamic> json) => _$ConversationModelFromJson(json);

  factory ConversationModel.fromSupabase(Map<String, dynamic> json) {
    ListingModel? listing;
    if (json['listings'] != null) {
      final l = json['listings'];
      listing = l is List ? (l.isNotEmpty ? ListingModel.fromSupabase(l.first) : null) : ListingModel.fromSupabase(l);
    }
    
    UserModel? otherParticipant;
    if (json['other_participant'] != null) {
      final p = json['other_participant'];
      otherParticipant = p is List ? (p.isNotEmpty ? UserModel.fromJson(p.first) : null) : UserModel.fromJson(p);
    }

    return ConversationModel.fromJson(json).copyWith(
      listing: listing,
      otherParticipant: otherParticipant,
    );
  }

  ConversationEntity toEntity() => ConversationEntity(
    id: id,
    listingId: listingId,
    participant1: participant1,
    participant2: participant2,
    lastMessageAt: lastMessageAt,
    listing: listing?.toEntity(),
    otherParticipant: otherParticipant?.toEntity(),
    lastMessage: lastMessage?.toEntity(),
    unreadCount: unreadCount,
  );
}
