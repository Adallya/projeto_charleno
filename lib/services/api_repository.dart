        import '../models/message.dart';

        abstract class ApiRepository {
          Future<List<Message>> getMessages();
          Future<Message> createMessage(String content, String author);
          Future<Message> updateMessage(String id, String content);
          Future<void> deleteMessage(String id);
        }
