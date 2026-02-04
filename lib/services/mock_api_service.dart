import 'package:uuid/uuid.dart';
import '../models/message.dart';
import 'api_repository.dart';

class MockApiService implements ApiRepository {
  final List<Message> _messages = [];
  final Uuid _uuid = const Uuid();

  MockApiService();

  @override
  Future<List<Message>> getMessages() async {
    await Future.delayed(const Duration(milliseconds: 800));
    _messages.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return List.from(_messages);
  }

  @override
  Future<Message> createMessage(String content, String author) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final newMessage = Message(
      id: _uuid.v4(),
      content: content,
      createdAt: DateTime.now(),
      author: author,
    );
    _messages.insert(0, newMessage);
    return newMessage;
  }

  @override
  Future<Message> updateMessage(String id, String content) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _messages.indexWhere((m) => m.id == id);
    if (index != -1) {
      final updatedMessage = _messages[index].copyWith(content: content);
      _messages[index] = updatedMessage;
      return updatedMessage;
    } else {
      throw Exception('Message not found');
    }
  }

  @override
  Future<void> deleteMessage(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _messages.removeWhere((m) => m.id == id);
  }
}
