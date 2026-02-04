import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import '../models/message.dart';
import 'api_repository.dart';

class HttpApiService implements ApiRepository {
  // Use 10.0.2.2 for Android emulator to access host localhost
  // Use localhost for iOS simulator or web
  final String baseUrl;

  HttpApiService({String? customBaseUrl}) 
      : baseUrl = customBaseUrl ?? (defaultBaseUrl);

  static String get defaultBaseUrl {
    if (kIsWeb) return 'http://127.0.0.1:8000';
    // Para acesso via celular (na mesma rede Wi-Fi) ou emulador
    return 'http://192.168.0.121:8000'; 
  }

  @override
  Future<List<Message>> getMessages() async {
    print('Fetching messages from: $baseUrl/messages'); // DEBUG
    final response = await http.get(Uri.parse('$baseUrl/messages'));

    if (response.statusCode == 200) {
      final List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => _fromJson(item)).toList();
    } else {
      throw Exception('Failed to load messages');
    }
  }

  @override
  Future<Message> createMessage(String content, String author) async {
    final response = await http.post(
      Uri.parse('$baseUrl/messages'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, dynamic>{
        'content': content,
        'author': author,
        // ID and createdAt handled by backend if not provided, 
        // but our model requires them. Backend returns full object.
      }),
    );

    if (response.statusCode == 200) {
      return _fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to create message');
    }
  }

  @override
  Future<Message> updateMessage(String id, String content) async {
    final response = await http.put(
      Uri.parse('$baseUrl/messages/$id'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, dynamic>{
        'content': content,
        'author': '', // Backend typically ignores this for update if we only update content
        'createdAt': DateTime.now().toIso8601String(), // Dummy
        'id': id,
      }),
    );

    if (response.statusCode == 200) {
      return _fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to update message');
    }
  }

  @override
  Future<void> deleteMessage(String id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/messages/$id'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete message');
    }
  }

  Message _fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'] as String,
      content: json['content'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      author: json['author'] as String,
      likes: json['likes'] as int? ?? 0,
    );
  }
}
