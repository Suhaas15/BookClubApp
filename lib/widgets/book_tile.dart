import 'package:flutter/material.dart';
import '../models/book.dart';
import 'book_image.dart';

/// Constants for BookTile styling
class _BookTileConstants {
  static const double cardElevation = 1.0;
  static const double cardCornerRadius = 16.0;
  static const double cardPadding = 16.0;
  static const double imageHeight = 120.0;
  static const double imageWidth = 90.0;
  static const double spacingBetweenElements = 16.0;
  static const double spacingAfterTitle = 6.0;
  static const double spacingAfterAuthor = 8.0;
  static const double descriptionLineHeight = 1.4;
  static const int maxTitleLines = 2;
  static const int maxAuthorLines = 1;
  static const int maxDescriptionLines = 3;
}

/// A reusable widget for displaying book information in a list tile format.
///
/// Displays a book's cover image alongside its title, author, and description
/// in a card layout with proper spacing and typography.
class BookTile extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;

  /// Creates a BookTile widget.
  ///
  /// [book] contains the book data to display.
  /// [onTap] is called when the tile is tapped.
  const BookTile({
    super.key,
    required this.book,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: _BookTileConstants.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(_BookTileConstants.cardCornerRadius),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius:
            BorderRadius.circular(_BookTileConstants.cardCornerRadius),
        child: Padding(
          padding: const EdgeInsets.all(_BookTileConstants.cardPadding),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BookImage(
                url: book.imageUrl,
                height: _BookTileConstants.imageHeight,
                width: _BookTileConstants.imageWidth,
              ),
              const SizedBox(width: _BookTileConstants.spacingBetweenElements),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      style: Theme.of(context).textTheme.titleMedium,
                      maxLines: _BookTileConstants.maxTitleLines,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(
                        height: _BookTileConstants.spacingAfterTitle),
                    Text(
                      book.author,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                      maxLines: _BookTileConstants.maxAuthorLines,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(
                        height: _BookTileConstants.spacingAfterAuthor),
                    Text(
                      book.description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant,
                            height: _BookTileConstants.descriptionLineHeight,
                          ),
                      maxLines: _BookTileConstants.maxDescriptionLines,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
