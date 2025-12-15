import '../../domain/entities/course.dart';

class CourseModel {
  final String id;
  final String title;
  final String institute;
  final double rating;
  final String image;
  final double? progress;
  final double? price;

  CourseModel({
    required this.id,
    required this.title,
    required this.institute,
    required this.rating,
    required this.image,
    this.progress,
    this.price,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      institute: json['institute'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      image: json['image'] as String? ?? '',
      progress: json['progress'] != null ? (json['progress'] as num).toDouble() : null,
      price: json['price'] != null ? (json['price'] as num).toDouble() : null,
    );
  }

  Course toEntity() => Course(
        id: id,
        title: title,
        institute: institute,
        rating: rating,
        image: image,
        progress: progress,
        price: price,
      );
}
