import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/chat_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/models/chat_model.dart';
import '../../data/models/message_model.dart';

final chatServiceProvider = Provider((ref) => ChatService());

final chatsProvider = StreamProvider<List<ChatModel>>((ref) {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) return Stream.value([]);

  return ref.read(chatServiceProvider).getChats(user.uid);
});

final messagesProvider =
    StreamProvider.family<List<MessageModel>, String>((ref, chatId) {
  return ref.read(chatServiceProvider).getMessages(chatId);
});