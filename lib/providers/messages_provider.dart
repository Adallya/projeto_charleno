import 'package:flutter/foundation.dart';
import '../models/message.dart';
import '../services/api_repository.dart';

class MessagesProvider with ChangeNotifier {
  final ApiRepository _apiRepository;
  List<Message> _messages = [];
  bool _isLoading = false;

  MessagesProvider(this._apiRepository);

  List<Message> get messages => _messages;
  bool get isLoading => _isLoading;

  Future<void> loadMessages() async {
    _isLoading = true;
    notifyListeners();
    try {
      _messages = await _apiRepository.getMessages();
    } catch (e) {
      // Handle error (could add an error state)
      if (kDebugMode) {
        print('Error loading messages: $e');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addMessage(String content, String author) async {
    try {
      final newMessage = await _apiRepository.createMessage(content, author);
      _messages.insert(0, newMessage);
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> editMessage(String id, String content) async {
    try {
      final updatedMessage = await _apiRepository.updateMessage(id, content);
      final index = _messages.indexWhere((m) => m.id == id);
      if (index != -1) {
        _messages[index] = updatedMessage;
        notifyListeners();
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> removeMessage(String id) async {
    try {
      await _apiRepository.deleteMessage(id);
      _messages.removeWhere((m) => m.id == id);
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }
}
