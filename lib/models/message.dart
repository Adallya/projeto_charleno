class Message {
  final String id;
  final String content;
  final DateTime createdAt;
  final String author;
  final int likes;

  Message({
    required this.id,
    required this.content,
    required this.createdAt,
    required this.author,
    this.likes = 0,
  });

  Message copyWith({
    String? id,
    String? content,
    DateTime? createdAt,
    String? author,
    int? likes,
  }) {
    return Message(
      id: id ?? this.id,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      author: author ?? this.author,
      likes: likes ?? this.likes,
    );
  }
}
