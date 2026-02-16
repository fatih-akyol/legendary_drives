class Car {
  final String id;
  final String name;
  final String brand;
  final String imageUrl;
  final String horsepower;
  final String topSpeed;
  final String acceleration; // 0-100 km/h
  final String description;

  Car({
    required this.id,
    required this.name,
    required this.brand,
    required this.imageUrl,
    required this.horsepower,
    required this.topSpeed,
    required this.acceleration,
    required this.description,
  });
}