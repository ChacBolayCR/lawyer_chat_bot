import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Legal Chat CR", style: TextStyle(fontSize: 24)),

            const SizedBox(height: 20),

            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: "Email"),
            ),

            TextField(
              controller: passCtrl,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Password"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                try {
                  await ref.read(authServiceProvider).login(
                        emailCtrl.text.trim(),
                        passCtrl.text.trim(),
                      );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Error al iniciar sesión")),
                  );
                }
              },
              child: const Text("Login"),
            ),

            TextButton(
              onPressed: () async {
                try {
                  await ref.read(authServiceProvider).register(
                        emailCtrl.text.trim(),
                        passCtrl.text.trim(),
                      );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Error al registrar")),
                  );
                }
              },
              child: const Text("Crear cuenta"),
            ),
          ],
        ),
      ),
    );
  }
}