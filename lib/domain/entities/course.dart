class Course {
  final String id;
  final String title;
  final String institute;
  final double rating;
  final String image;
  final double? progress;
  final double? price;

  const Course({
    required this.id,
    required this.title,
    required this.institute,
    required this.rating,
    required this.image,
    this.progress,
    this.price,
  });
}
