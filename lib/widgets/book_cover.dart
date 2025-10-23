import 'package:flutter/material.dart';
import '../models/book.dart';
import 'book_image.dart';

/// Constants for BookCover styling
class _BookCoverConstants {
  static const double coverSize = 120.0;
  static const double cornerRadius = 12.0;
}

/// A widget for displaying book cover images only (no text).
///
/// Used in the horizontal scrolling section to show just the book covers.
/// Tapping a cover opens the detail view for that book.
class BookCover extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;

  /// Creates a BookCover widget.
  ///
  /// [book] contains the book data to display.
  /// [onTap] is called when the cover is tapped.
  const BookCover({
    super.key,
    required this.book,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: _BookCoverConstants.coverSize,
        height: _BookCoverConstants.coverSize,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(_BookCoverConstants.cornerRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(_BookCoverConstants.cornerRadius),
          child: BookImage(
            url: book.imageUrl,
            width: _BookCoverConstants.coverSize,
            height: _BookCoverConstants.coverSize,
          ),
        ),
      ),
    );
  }
}
