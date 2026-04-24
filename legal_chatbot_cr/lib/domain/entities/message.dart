enum Sender { user, bot }

class Message {
  final String id;
  final String chatId;
  final Sender sender;
  final String content;
  final DateTime timestamp;

  Message({
    required this.id,
    required this.chatId,
    required this.sender,
    required this.content,
    required this.timestamp,
  });
}