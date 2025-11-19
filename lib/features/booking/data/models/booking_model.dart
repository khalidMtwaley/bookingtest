class BookingModel {
  final String id;
  final String userId;
  final String classId;
  final String status;
  final String createdAt;

  BookingModel({
    required this.id,
    required this.userId,
    required this.classId,
    required this.status,
    required this.createdAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      classId: json['classId'] ?? '',
      status: json['status'] ?? '',
      createdAt: json['createdAt'] ?? '',
    );
  }
}
