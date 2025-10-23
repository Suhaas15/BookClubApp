import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/book.dart';

part 'book_state.dart';

/// Constants for timing and delays
class _BookCubitConstants {
  static const Duration initDelay = Duration(milliseconds: 350);
  static const Duration sortDelay = Duration(milliseconds: 120);
}

/// Cubit for managing book state including loading, sorting, and navigation.
///
/// Handles the main business logic for the Book Club app including:
/// - Initial data loading with sample books
/// - Sorting books by author or title with stable sorting
/// - Navigation between list and detail views
/// - Loading state management
class BookCubit extends Cubit<BookState> {
  BookCubit() : super(BookState.initial()) {
    init();
  }

  /// Initializes the cubit by loading sample books with a simulated delay.
  ///
  /// Sets loading state, waits for the delay, then populates the state
  /// with sample books sorted by author.
  void init() async {
    emit(state.copyWith(isLoading: true));

    // Simulate loading delay
    await Future.delayed(_BookCubitConstants.initDelay);

    // Seed with sample books using real book cover images
    final List<Book> sampleBooks = [
      const Book(
        id: '2',
        title: '1984',
        author: 'George Orwell',
        description:
            'A dystopian social science fiction novel about totalitarian control.',
        imageUrl: 'https://m.media-amazon.com/images/I/71kxa1-0mfL._SX342_SY445_.jpg',
      ),
      const Book(
        id: '3',
        title: 'Pride and Prejudice',
        author: 'Jane Austen',
        description:
            'A romantic novel of manners written in the early 19th century.',
        imageUrl: 'https://m.media-amazon.com/images/I/71Q1tPupKjL._SX342_SY445_.jpg',
      ),
      const Book(
        id: '4',
        title: 'The Great Gatsby',
        author: 'F. Scott Fitzgerald',
        description:
            'A story of the fabulously wealthy Jay Gatsby and his love for Daisy Buchanan.',
        imageUrl: 'https://m.media-amazon.com/images/I/71FTb9X6wsL._SX342_SY445_.jpg',
      ),
      const Book(
        id: '5',
        title: 'The Catcher in the Rye',
        author: 'J.D. Salinger',
        description:
            'A coming-of-age story about teenage rebellion and alienation.',
        imageUrl: 'https://m.media-amazon.com/images/I/81OthjkJBuL._SX342_SY445_.jpg',
      ),
      const Book(
        id: '6',
        title: 'Lord of the Flies',
        author: 'William Golding',
        description:
            'A story about a group of boys stranded on an island and their descent into savagery.',
        imageUrl: 'https://m.media-amazon.com/images/I/81WZ6QvGZ2L._SX342_SY445_.jpg',
      ),
    ];

    // Sort by author initially
    sampleBooks.sort((a, b) => a.author.compareTo(b.author));

    emit(state.copyWith(
      books: sampleBooks,
      isLoading: false,
      sortMode: SortMode.author,
      view: ViewMode.list,
    ));
  }

  /// Sorts books by the specified mode with stable sorting.
  ///
  /// If sorting by the same mode, briefly toggles loading state to provide
  /// visual feedback. Uses stable sorting with secondary criteria:
  /// - Author mode: Primary by author, secondary by title
  /// - Title mode: Primary by title, secondary by author
  void sortBy(SortMode mode) async {
    if (mode == state.sortMode) {
      // Emit loading state, delay, then emit same state with loading=false
      emit(state.copyWith(isLoading: true));
      await Future.delayed(_BookCubitConstants.sortDelay);
      emit(state.copyWith(isLoading: false));
      return;
    }

    List<Book> sortedBooks = List.from(state.books);

    // Stable sorting with secondary sort criteria
    if (mode == SortMode.author) {
      sortedBooks.sort((a, b) {
        int authorComparison = a.author.compareTo(b.author);
        if (authorComparison != 0) return authorComparison;
        return a.title.compareTo(b.title); // Secondary sort by title
      });
    } else {
      sortedBooks.sort((a, b) {
        int titleComparison = a.title.compareTo(b.title);
        if (titleComparison != 0) return titleComparison;
        return a.author.compareTo(b.author); // Secondary sort by author
      });
    }

    emit(state.copyWith(
      books: sortedBooks,
      sortMode: mode,
      isLoading: false,
    ));
  }

  /// Opens the detail view for the specified book.
  ///
  /// Changes the view mode to detail and sets the selected book.
  void openDetail(Book book) {
    emit(state.copyWith(
      view: ViewMode.detail,
      selected: book,
    ));
  }

  /// Returns to the list view from detail view.
  ///
  /// Changes the view mode back to list and clears the selected book.
  void backToList() {
    emit(state.copyWith(
      view: ViewMode.list,
      selected: null,
    ));
  }
}
