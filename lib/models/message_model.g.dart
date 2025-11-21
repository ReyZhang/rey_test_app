// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageModel _$MessageModelFromJson(Map<String, dynamic> json) => MessageModel(
  json['name'] as String,
  json['avatar'] as String,
  json['message'] as String,
  (json['unread'] as num).toInt(),
  json['createtime'] as String,
  (json['checkCount'] as num).toInt(),
);

Map<String, dynamic> _$MessageModelToJson(MessageModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'avatar': instance.avatar,
      'message': instance.message,
      'unread': instance.unread,
      'createtime': instance.createtime,
      'checkCount': instance.checkCount,
    };
