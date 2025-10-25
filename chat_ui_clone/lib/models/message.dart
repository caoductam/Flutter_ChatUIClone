class Message {
  final String text;
  final bool isSentByMe;
  final DateTime timestamp;
  final String? senderName;

  Message({
    required this.text,
    required this.isSentByMe,
    required this.timestamp,
    this.senderName,
  });
}
