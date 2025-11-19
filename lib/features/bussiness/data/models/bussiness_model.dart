class BusinessModel {
  final String id;
  final String ownerId;
  final String name;
  final String description;
  final double lat;
  final double lng;
  final String address;

  BusinessModel({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.description,
    required this.lat,
    required this.lng,
    required this.address,
  });

  factory BusinessModel.fromJson(Map<String, dynamic> json) {
    return BusinessModel(
      id: json['id'],
      ownerId: json['ownerId'],
      name: json['name'],
      description: json['description'],
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      address: json['address'],
    );
  }
}
