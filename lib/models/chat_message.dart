class ChatMessage {
  final String username;
  final String message;
  final String timestamp;
  final String avatarUrl;

  ChatMessage({
    required this.username,
    required this.message,
    required this.timestamp,
    this.avatarUrl = '',
  });
}