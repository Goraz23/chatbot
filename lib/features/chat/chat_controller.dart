import 'package:flutter/material.dart';
import '../../core/models.dart';
import 'chat_repository.dart';

class ChatController extends ChangeNotifier {
  final ChatRepository _repo = ChatRepository();
  final List<Message> _messages = [];
  bool _loading = false;
  String? _error;

  List<Message> get messages => _messages;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> send(String text) async {
    if (text.trim().isEmpty) return;
    _messages.add(Message(role: 'user', content: text));
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final answer = await _repo.ask(text, _messages);
      _messages.add(Message(role: 'assistant', content: answer));
    } catch (e) {
      _error = e.toString();
    }

    _loading = false;
    notifyListeners();
  }
}
