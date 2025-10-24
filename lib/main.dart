import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/chat/chat_controller.dart';
import 'features/chat/chat_screen.dart';

void main() {
  runApp(const ChatbotRagApp());
}

class ChatbotRagApp extends StatelessWidget {
  const ChatbotRagApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatController()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Chatbot RAG',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
        home: const ChatScreen(),
      ),
    );
  }
}
