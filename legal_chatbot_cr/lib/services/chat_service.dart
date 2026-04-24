import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/models/chat_model.dart';
import '../data/models/message_model.dart';

class ChatService {
  final _db = FirebaseFirestore.instance;

  // Crear chat
  Future<String> createChat(String userId) async {
    final doc = await _db.collection('chats').add({
      'userId': userId,
      'title': 'Nueva conversación',
      'createdAt': Timestamp.now(),
    });

    return doc.id;
  }

  // Obtener chats
  Stream<List<ChatModel>> getChats(String userId) {
    return _db
        .collection('chats')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => ChatModel.fromMap(d.data(), d.id)).toList());
  }

  // Obtener mensajes
  Stream<List<MessageModel>> getMessages(String chatId) {
    return _db
        .collection('messages')
        .where('chatId', isEqualTo: chatId)
        .orderBy('timestamp')
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => MessageModel.fromMap(d.data(), d.id)).toList());
  }

  // Enviar mensaje
  Future<void> sendMessage(MessageModel msg) async {
    await _db.collection('messages').add(msg.toMap());
  }
}