import 'package:json_annotation/json_annotation.dart';

part 'message_model.g.dart';

@JsonSerializable()
class MessageModel extends Object {
  @JsonKey(name: 'name')
  String name;

  @JsonKey(name: 'avatar')
  String avatar;

  @JsonKey(name: 'message')
  String message;

  @JsonKey(name: 'unread')
  int unread;

  @JsonKey(name: 'createtime')
  String createtime;

  @JsonKey(name: 'checkCount')
  int checkCount;

  MessageModel(
    this.name,
    this.avatar,
    this.message,
    this.unread,
    this.createtime,
    this.checkCount,
  );

  factory MessageModel.fromJson(Map<String, dynamic> srcJson) =>
      _$MessageModelFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MessageModelToJson(this);
}
