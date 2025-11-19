class ClassModel {
  final String id;
  final String businessId;
  final String title;
  final String description;
  final int capacity;
  final double price;
  final String startTime;
  final String endTime;

  ClassModel({
    required this.id,
    required this.businessId,
    required this.title,
    required this.description,
    required this.capacity,
    required this.price,
    required this.startTime,
    required this.endTime,
  });

  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(
      id: json['id'],
      businessId: json['businessId'],
      title: json['title'],
      description: json['description'],
      capacity: json['capacity'],
      price: (json['price'] as num).toDouble(),
      startTime: json['start_time'],
      endTime: json['end_time'],
    );
  }
}
