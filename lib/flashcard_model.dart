class FlashcardModel {
  final String front;
  final String back;

  FlashcardModel({
    required this.front,
    required this.back,
  });

  factory FlashcardModel.fromJson(Map<String, dynamic> json) {
    return FlashcardModel(
      front: json["front"] ?? "",
      back: json["back"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "front": front,
      "back": back,
    };
  }
}