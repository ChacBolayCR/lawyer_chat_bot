import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/chat_provider.dart';
import '../../data/models/message_model.dart';
import '../../domain/entities/message.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final String chatId;

  const ChatScreen({super.key, required this.chatId});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final controller = TextEditingController();

  Future<void> send() async {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    final user = ref.read(userProvider).value;
    if (user == null) return;

    final allowed = PlanRules.canSend(user.plan, user.messageCount);

    if (!allowed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mejora tu plan para continuar"),
        ),
      );
      return;
    }

    final msg = MessageModel(
      id: '',
      chatId: widget.chatId,
      sender: Sender.user,
      content: text,
      timestamp: DateTime.now(),
    );

    await ref.read(chatServiceProvider).sendMessage(msg);

    // 👇 AQUÍ incrementas el contador
    await FirebaseFirestore.instance
      .collection('users')
      .doc(user.id)
      .update({
        'messageCount': FieldValue.increment(1),
      });

    controller.clear();

    // respuesta mock
    await Future.delayed(const Duration(seconds: 1));

    final bot = MessageModel(
      id: '',
      chatId: widget.chatId,
      sender: Sender.bot,
      content: "Respuesta legal simulada...",
      timestamp: DateTime.now(),
    );

    await ref.read(chatServiceProvider).sendMessage(bot);
  }

  @override
  Widget build(BuildContext context) {
    final messagesAsync =
        ref.watch(messagesProvider(widget.chatId));

    return Scaffold(
      appBar: AppBar(title: const Text("Chat")),
      body: Column(
        children: [
          Expanded(
            child: messagesAsync.when(
              data: (messages) => ListView(
                children: messages.map((m) {
                  final isUser = m.sender == Sender.user;

                  return Align(
                    alignment: isUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isUser
                            ? Colors.blue
                            : Colors.grey[300],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(m.content),
                    ),
                  );
                }).toList(),
              ),
              loading: () =>
                  const CircularProgressIndicator(),
              error: (_, __) => const Text("Error"),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(controller: controller),
              ),
              IconButton(
                onPressed: send,
                icon: const Icon(Icons.send),
              )
            ],
          )
        ],
      ),
    );
  }
}