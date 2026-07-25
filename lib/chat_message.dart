class ChatMessage {
  final String message;
  final bool isUser;
  final DateTime time;

  ChatMessage({
    required this.message,
    required this.isUser,
    required this.time,
  });

  Map<String, dynamic> toJson() {
    return {
      "message": message,
      "isUser": isUser,
      "time": time.toIso8601String(),
    };
  }

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      message: json["message"],
      isUser: json["isUser"],
      time: DateTime.parse(json["time"]),
    );
  }
}