import 'package:equatable/equatable.dart';

/// A data model representing a book with all its metadata.
///
/// Extends Equatable for efficient state comparison and performance optimization.
/// All fields are required and immutable for data integrity.
class Book extends Equatable {
  final String id;
  final String title;
  final String author;
  final String description;
  final String imageUrl;

  /// Creates a Book instance with all required fields.
  ///
  /// All parameters are required:
  /// - [id]: Unique identifier for the book
  /// - [title]: The book's title
  /// - [author]: The book's author
  /// - [description]: A description of the book
  /// - [imageUrl]: URL to the book's cover image (can be 'asset:' prefixed for local assets)
  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.imageUrl,
  });

  @override
  List<Object> get props => [id, title, author, description, imageUrl];
}
