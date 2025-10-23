import 'package:flutter/material.dart';

/// Mock implementation of Image.network for testing
class MockImage extends StatelessWidget {
  final String url;
  final BoxFit? fit;
  final Widget Function(BuildContext, Object, StackTrace?)? errorBuilder;
  final Widget Function(BuildContext, Widget, ImageChunkEvent?)? loadingBuilder;

  const MockImage({
    super.key,
    required this.url,
    this.fit,
    this.errorBuilder,
    this.loadingBuilder,
  });

  @override
  Widget build(BuildContext context) {
    // Return a simple colored container as placeholder
    return Container(
      color: Colors.grey[300],
      child: const Center(
        child: Icon(
          Icons.image,
          color: Colors.grey,
          size: 40,
        ),
      ),
    );
  }
}

/// Override Image.network during tests
void setupMockImageNetwork() {
  // This would be called in test setup if needed
  // For now, we'll rely on the asset images which don't require network
}
