import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/book_cubit.dart';
import '../models/book.dart';
import '../widgets/book_image.dart';

/// Constants for BookDetailPage styling
class _BookDetailPageConstants {
  static const EdgeInsets pagePadding = EdgeInsets.all(16);
  static const double imageHeight = 300.0;
  static const double imageWidth = 225.0;
  static const double spacingAfterImage = 24.0;
  static const double spacingAfterTitle = 8.0;
  static const double spacingAfterAuthor = 24.0;
  static const double spacingAfterDescriptionLabel = 8.0;
  static const double descriptionLineHeight = 1.5;
}

/// A page displaying detailed information about a selected book.
///
/// Shows the book's cover image, title, author, and description in a scrollable layout
/// with a back button to return to the list view.
class BookDetailPage extends StatelessWidget {
  final Book book;

  /// Creates a BookDetailPage widget.
  ///
  /// [book] contains the book data to display in detail.
  const BookDetailPage({
    super.key,
    required this.book,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Book Details',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.read<BookCubit>().backToList();
          },
        ),
      ),
      body: ListView(
        padding: _BookDetailPageConstants.pagePadding,
        children: [
          Center(
            child: BookImage(
              url: book.imageUrl,
              height: _BookDetailPageConstants.imageHeight,
              width: _BookDetailPageConstants.imageWidth,
            ),
          ),
          const SizedBox(height: _BookDetailPageConstants.spacingAfterImage),
          Text(
            book.title,
            style: Theme.of(context).textTheme.headlineLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: _BookDetailPageConstants.spacingAfterTitle),
          Text(
            'by ${book.author}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: _BookDetailPageConstants.spacingAfterAuthor),
          Text(
            'Description',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(
              height: _BookDetailPageConstants.spacingAfterDescriptionLabel),
          Text(
            book.description,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: _BookDetailPageConstants.descriptionLineHeight,
                ),
          ),
        ],
      ),
    );
  }
}
