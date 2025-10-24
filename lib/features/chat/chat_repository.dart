import 'package:dio/dio.dart';
import '../../core/api_client.dart';
import '../../core/models.dart';

class ChatRepository {
  final Dio _client = apiClient.client;

  Future<String> ask(String message, List<Message> history) async {
    try {
      final response = await _client.post('/chat', data: {
        'message': message,
        'history': history.map((m) => m.toJson()).toList(),
      });

      return response.data['answer'] ?? 'Sin respuesta del servidor.';
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}
