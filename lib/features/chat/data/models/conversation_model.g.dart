// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessageModel _$MessageModelFromJson(Map<String, dynamic> json) =>
    _MessageModel(
      id: json['id'] as String,
      conversationId: json['conversation_id'] as String,
      senderId: json['sender_id'] as String,
      content: json['content'] as String,
      isRead: json['is_read'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$MessageModelToJson(_MessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'conversation_id': instance.conversationId,
      'sender_id': instance.senderId,
      'content': instance.content,
      'is_read': instance.isRead,
      'created_at': instance.createdAt.toIso8601String(),
    };

_ConversationModel _$ConversationModelFromJson(Map<String, dynamic> json) =>
    _ConversationModel(
      id: json['id'] as String,
      listingId: json['listing_id'] as String,
      participant1: json['participant_1'] as String,
      participant2: json['participant_2'] as String,
      lastMessageAt: DateTime.parse(json['last_message_at'] as String),
      listing: json['listings'] == null
          ? null
          : ListingModel.fromJson(json['listings'] as Map<String, dynamic>),
      otherParticipant: json['other_participant'] == null
          ? null
          : UserModel.fromJson(
              json['other_participant'] as Map<String, dynamic>,
            ),
      lastMessage: json['last_message'] == null
          ? null
          : MessageModel.fromJson(json['last_message'] as Map<String, dynamic>),
      unreadCount: (json['unread_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ConversationModelToJson(_ConversationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'listing_id': instance.listingId,
      'participant_1': instance.participant1,
      'participant_2': instance.participant2,
      'last_message_at': instance.lastMessageAt.toIso8601String(),
      'listings': instance.listing,
      'other_participant': instance.otherParticipant,
      'last_message': instance.lastMessage,
      'unread_count': instance.unreadCount,
    };
