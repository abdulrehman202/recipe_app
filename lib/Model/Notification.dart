
import 'package:json_annotation/json_annotation.dart';

part 'Notification.g.dart';

@JsonSerializable()
class UserNotification{
  String to;
  String from;
  String content;
  DateTime? time = DateTime.now();

  UserNotification(
    this.to,
    this.from,
    this.content,
    {this.time}
  );
  
  factory UserNotification.fromJson(Map<String, dynamic> json) => _$UserNotificationFromJson(json);
  Map<String, dynamic> toJson() => _$UserNotificationToJson(this);
}