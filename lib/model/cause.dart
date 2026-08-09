import 'package:equatable/equatable.dart';

/// Represents a single cause.
/// 
/// Data is fetched from JSONPlaceholder API (posts endpoint).
/// - id: Unique identifier for the cause
/// - title: The cause title (mapped from post title)
/// - description: Full description (mapped from post body)
/// - category: Derived from userId (see const/category_mapping.dart)
/// - imageUrl: Placeholder image URL (picsum.photos)
/// - isFavorite: Whether this cause is marked as favorite
class Cause extends Equatable {
  final int id;
  final String title;
  final String description;
  final String category;
  final String imageUrl;
  final bool isFavorite;
  final int userId;

  const Cause({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.imageUrl,
    required this.isFavorite,
    required this.userId,
  });

  /// Creates a copy of this Cause with optional field overrides.
  Cause copyWith({
    int? id,
    String? title,
    String? description,
    String? category,
    String? imageUrl,
    bool? isFavorite,
    int? userId,
  }) {
    return Cause(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      isFavorite: isFavorite ?? this.isFavorite,
      userId: userId ?? this.userId,
    );
  }

  /// Creates a Cause from JSON response from JSONPlaceholder.
  /// Maps: title → title, body → description, userId → category
  factory Cause.fromJson(Map<String, dynamic> json) {
    final int id = json['id'] as int;
    final int userId = json['userId'] as int;

    return Cause(
      id: id,
      title: json['title'] as String,
      description: json['body'] as String,
      category: _getCategoryFromUserId(userId),
      imageUrl: 'https://picsum.photos/seed/$id/400/300',
      isFavorite: false,
      userId: userId,
    );
  }

  /// Converts this Cause to JSON (for storage or transmission).
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'imageUrl': imageUrl,
      'isFavorite': isFavorite,
      'userId': userId,
    };
  }

  /// Maps userId (1-10) to a category name.
  /// 
  /// Mapping logic (cycles through 5 categories):
  /// userId 1,6 → Health
  /// userId 2,7 → Education
  /// userId 3,8 → Emergency
  /// userId 4,9 → Environment
  /// userId 5,10 → Empowerment
  static String _getCategoryFromUserId(int userId) {
    final categories = [
      'Health',
      'Education',
      'Emergency',
      'Environment',
      'Empowerment',
    ];
    // Map userId (1-10) to category by using modulo to cycle
    final index = ((userId - 1) % categories.length);
    return categories[index];
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        category,
        imageUrl,
        isFavorite,
        userId,
      ];
}
