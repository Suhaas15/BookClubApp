part of 'book_cubit.dart';

enum SortMode { author, title }

enum ViewMode { list, detail }

class BookState extends Equatable {
  final List<Book> books;
  final SortMode sortMode;
  final ViewMode view;
  final Book? selected;
  final bool isLoading;

  const BookState({
    required this.books,
    required this.sortMode,
    required this.view,
    this.selected,
    required this.isLoading,
  });

  factory BookState.initial() {
    return const BookState(
      books: [],
      sortMode: SortMode.author,
      view: ViewMode.list,
      selected: null,
      isLoading: false,
    );
  }

  BookState copyWith({
    List<Book>? books,
    SortMode? sortMode,
    ViewMode? view,
    Book? selected,
    bool? isLoading,
  }) {
    return BookState(
      books: books ?? this.books,
      sortMode: sortMode ?? this.sortMode,
      view: view ?? this.view,
      selected: selected ?? this.selected,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [books, sortMode, view, selected, isLoading];
}
