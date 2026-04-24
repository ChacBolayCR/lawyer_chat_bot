import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/message.dart';

class MessageModel extends Message {
  MessageModel({
    required super.id,
    required super.chatId,
    required super.sender,
    required super.content,
    required super.timestamp,
  });

  factory MessageModel.fromMap(Map<String, dynamic> map, String id) {
    return MessageModel(
      id: id,
      chatId: map['chatId'],
      sender: map['sender'] == 'user' ? Sender.user : Sender.bot,
      content: map['content'],
      timestamp: (map['timestamp'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'chatId': chatId,
      'sender': sender.name,
      'content': content,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }
}