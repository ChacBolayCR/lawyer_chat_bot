import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/chat_provider.dart';
import 'chat_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatsAsync = ref.watch(chatsProvider);
    final userAsync = ref.watch(userProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Legal Chat CR")),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final user = FirebaseAuth.instance.currentUser;
          final chatId = await ref
              .read(chatServiceProvider)
              .createChat(user!.uid);

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ChatScreen(chatId: chatId),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      body:body: Column(
        children: [
        //HEADER CON PLAN
        userAsync.when(
          data: (user) => Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              "Plan: ${user?.plan.name ?? 'guest'}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          loading: () => const SizedBox(),
          error: (_, __) => const Text("Error"),
        ),

        //LISTA DE CHATS
        Expanded(
          child: chatsAsync.when(
            data: (chats) => ListView(
              children: chats.map((chat) {
                return ListTile(
                  title: Text(chat.title),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChatScreen(chatId: chat.id),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
            loading: () =>
              const Center(child: CircularProgressIndicator()),
            error: (_, __) => const Text("Error"),
          ),
        ),
      ],
    ),
    );
  }
}