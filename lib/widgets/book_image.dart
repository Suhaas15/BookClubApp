import 'package:flutter/material.dart';

/// Constants for BookImage styling
class _BookImageConstants {
  static const double cornerRadius = 12.0;
  static const double shadowBlurRadius = 8.0;
  static const double shadowOffsetY = 2.0;
  static const double shadowOpacity = 0.08;
  static const double aspectRatio = 3 / 4;
  static const double errorIconSize = 40.0;
  static const double loadingStrokeWidth = 2.0;
}

/// A reusable widget for displaying book cover images.
///
/// Supports both local assets (with 'asset:' prefix) and network images.
/// Features rounded corners, proper aspect ratio, loading states, and error handling.
class BookImage extends StatelessWidget {
  final String url;
  final double? height;
  final double? width;

  /// Creates a BookImage widget.
  ///
  /// [url] can be either a network URL or a local asset path prefixed with 'asset:'.
  /// [height] and [width] are optional; if not provided, the widget will size itself.
  const BookImage({
    super.key,
    required this.url,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_BookImageConstants.cornerRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withValues(alpha: _BookImageConstants.shadowOpacity),
            blurRadius: _BookImageConstants.shadowBlurRadius,
            offset: const Offset(0, _BookImageConstants.shadowOffsetY),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_BookImageConstants.cornerRadius),
        child: AspectRatio(
          aspectRatio: _BookImageConstants.aspectRatio,
          child: url.startsWith('asset:')
              ? Image.asset(
                  url.substring(6), // Remove 'asset:' prefix
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[200],
                      child: const Icon(
                        Icons.book,
                        color: Colors.grey,
                        size: _BookImageConstants.errorIconSize,
                      ),
                    );
                  },
                )
              : Image.network(
                  url,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: Colors.grey[200],
                      child: const Center(
                        child: CircularProgressIndicator(
                          strokeWidth: _BookImageConstants.loadingStrokeWidth,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.grey),
                        ),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[200],
                      child: const Icon(
                        Icons.book,
                        color: Colors.grey,
                        size: _BookImageConstants.errorIconSize,
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
