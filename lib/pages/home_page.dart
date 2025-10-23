import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/book_cubit.dart';
import 'book_detail_page.dart';

/// Constants for HomePage styling
class _HomePageConstants {
  static const Duration animationDuration = Duration(milliseconds: 300);
}

/// The main page of the Book Club app.
///
/// Manages the overall app state and handles navigation between list and detail views
/// using AnimatedSwitcher for smooth transitions.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<BookCubit>().init();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookCubit, BookState>(
      builder: (context, state) {
        return AnimatedSwitcher(
          duration: _HomePageConstants.animationDuration,
          child: state.view == ViewMode.list
              ? const _BookListView(key: ValueKey('list'))
              : BookDetailPage(
                  key: const ValueKey('detail'),
                  book: state.selected!,
                ),
        );
      },
    );
  }
}

class _BookListView extends StatefulWidget {
  const _BookListView({super.key});

  @override
  State<_BookListView> createState() => _BookListViewState();
}

class _BookListViewState extends State<_BookListView> {
  final ScrollController _scrollController = ScrollController();
  SortMode? _previousSortMode;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BookCubit, BookState>(
      listener: (context, state) {
        // Reset scroll position when sort mode changes
        if (_previousSortMode != null && _previousSortMode != state.sortMode) {
          if (_scrollController.hasClients) {
            _scrollController.animateTo(
              0.0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }
        }
        _previousSortMode = state.sortMode;
      },
      child: BlocBuilder<BookCubit, BookState>(
        builder: (context, state) {
          return Scaffold(
          appBar: AppBar(
            leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
            title: const Text('Book Club Home'),
            actions: [
              IconButton(icon: const Icon(Icons.search), onPressed: () {}),
            ],
          ),
          body: Builder(builder: (context) {
            final state = context.watch<BookCubit>().state;
            if (state.isLoading) return const Center(child: CircularProgressIndicator());

            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sort chips row
                  Row(
                    children: [
                      Text('Sort by', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(width: 12),
                      ChoiceChip(
                        label: const Text('Author'),
                        selected: state.sortMode == SortMode.author,
                        onSelected: (_) => context.read<BookCubit>().sortBy(SortMode.author),
                      ),
                      const SizedBox(width: 12),
                      ChoiceChip(
                        label: const Text('Title'),
                        selected: state.sortMode == SortMode.title,
                        onSelected: (_) => context.read<BookCubit>().sortBy(SortMode.title),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Section header
                  Text('Books',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),

                  // HORIZONTAL SCROLLER (this replaces the vertical list)
                  SizedBox(
                    height: 190, // adjust to your Figma
                    child: ListView.separated(
                      controller: _scrollController,
                      scrollDirection: Axis.horizontal, // <— FORCE HORIZONTAL
                      itemCount: state.books.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 16),
                      itemBuilder: (context, i) {
                        final book = state.books[i];
                        return InkWell(
                          onTap: () => context.read<BookCubit>().openDetail(book),
                          borderRadius: BorderRadius.circular(12),
                          child: AspectRatio(
                            aspectRatio: 3 / 4,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: book.imageUrl.startsWith('asset:')
                                  ? Image.asset(
                                      book.imageUrl.substring(6), // Remove 'asset:' prefix
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Container(
                                          color: Colors.grey.shade200,
                                          alignment: Alignment.center,
                                          child: const Icon(Icons.broken_image_outlined),
                                        );
                                      },
                                    )
                                  : Image.network(
                                      book.imageUrl,
                                      fit: BoxFit.cover,
                                      loadingBuilder: (context, child, progress) {
                                        if (progress == null) return child;
                                        return Container(color: Colors.black12, alignment: Alignment.center,
                                          child: const CircularProgressIndicator());
                                      },
                                      errorBuilder: (context, _, __) => Container(
                                        color: Colors.grey.shade200,
                                        alignment: Alignment.center,
                                        child: const Icon(Icons.broken_image_outlined),
                                      ),
                                    ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }),
        );
        },
      ),
    );
  }
}
