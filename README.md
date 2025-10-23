# Book Club App

A Flutter application for managing and browsing a collection of books with sorting capabilities and detailed views.

## How to Run

### Quick Start
```bash
# Clean, get dependencies, and run
flutter clean && flutter pub get && flutter run
```

### Individual Commands
```bash
# Clean build artifacts
flutter clean

# Install dependencies
flutter pub get

# Run the app
flutter run

# Run tests
flutter test
```

## Project Structure

```
lib/
├── main.dart                 # App entry point with MaterialApp and BlocProvider
├── models/
│   └── book.dart            # Book data model with Equatable
├── cubit/
│   ├── book_cubit.dart      # BLoC state management logic
│   └── book_state.dart      # State definitions and enums
├── pages/
│   ├── home_page.dart       # Main page with AnimatedSwitcher
│   └── book_detail_page.dart # Book detail view
└── widgets/
    ├── book_image.dart      # Reusable image widget (asset + network)
    └── book_tile.dart       # Book list item widget

test/
├── widget_test.dart         # Widget tests for main flows
└── test_helpers.dart       # Test utilities and mocks

assets/
└── books/                  # Book cover images
    ├── book1.png
    ├── book2.png
    ├── book3.png
    └── book4.png
```

## State Flow Diagram

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   BookCubit     │    │    BookState      │    │     UI Layer    │
│                 │    │                  │    │                 │
│ init()          │───▶│ isLoading: true  │───▶│ CircularProgress│
│                 │    │ books: []        │    │                 │
│                 │    │ view: list       │    │                 │
└─────────────────┘    └──────────────────┘    └─────────────────┘
         │                       │                       │
         │ 350ms delay           │                       │
         ▼                       ▼                       ▼
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│                 │    │ isLoading: false │    │                 │
│ seedBooks()     │───▶│ books: [4 books] │───▶│ ListView with   │
│ sortByAuthor()  │    │ sortMode: author │    │ BookTiles       │
│                 │    │ view: list       │    │                 │
└─────────────────┘    └──────────────────┘    └─────────────────┘
         │                       │                       │
         │ openDetail(book)      │                       │
         ▼                       ▼                       ▼
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│                 │    │ view: detail     │    │                 │
│                 │───▶│ selected: book  │───▶│ BookDetailPage  │
│                 │    │ isLoading: false │    │ with back btn   │
└─────────────────┘    └──────────────────┘    └─────────────────┘
         │                       │                       │
         │ backToList()          │                       │
         ▼                       ▼                       ▼
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│                 │    │ view: list       │    │                 │
│                 │───▶│ selected: null  │───▶│ ListView        │
│                 │    │ isLoading: false │    │                 │
└─────────────────┘    └──────────────────┘    └─────────────────┘
         │                       │                       │
         │ sortBy(mode)          │                       │
         ▼                       ▼                       ▼
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│                 │    │ isLoading: true  │    │                 │
│ stableSort()    │───▶│ (brief toggle)   │───▶│ Loading flash   │
│                 │    │ isLoading: false │    │                 │
│                 │    │ books: sorted    │    │                 │
└─────────────────┘    └──────────────────┘    └─────────────────┘
```

## How to Add a New Book

### 1. Add Image Asset
```bash
# Place your book cover image in assets/books/
cp your_book_cover.jpg assets/books/book5.png
```

### 2. Update BookCubit
In `lib/cubit/book_cubit.dart`, add to the `sampleBooks` list:

```dart
const Book(
  id: '5',
  title: 'Your Book Title',
  author: 'Author Name',
  description: 'Book description here...',
  imageUrl: 'asset:assets/books/book5.png',
),
```

### 3. Update pubspec.yaml (if needed)
If adding new asset directories:
```yaml
flutter:
  assets:
    - assets/books/
    - assets/new_folder/  # Add new folders here
```

## How Sorting Works

### Stable Sorting Implementation
The app uses **stable sorting** with secondary criteria:

```dart
// Author mode: Primary by author, secondary by title
sortedBooks.sort((a, b) {
  int authorComparison = a.author.compareTo(b.author);
  if (authorComparison != 0) return authorComparison;
  return a.title.compareTo(b.title); // Secondary sort
});

// Title mode: Primary by title, secondary by author  
sortedBooks.sort((a, b) {
  int titleComparison = a.title.compareTo(b.title);
  if (titleComparison != 0) return titleComparison;
  return a.author.compareTo(b.author); // Secondary sort
});
```

### Equatable Optimization
The `Book` model extends `Equatable` to enable efficient state comparisons:

```dart
class Book extends Equatable {
  final String id;
  final String title;
  final String author;
  final String description;
  final String imageUrl;

  @override
  List<Object> get props => [id, title, author, description, imageUrl];
}
```

**Benefits:**
- ✅ **Skip Rebuilds**: If books list hasn't changed, UI won't rebuild
- ✅ **Performance**: Prevents unnecessary widget rebuilds
- ✅ **Memory Efficient**: Only rebuilds when actual data changes

### Loading Toggle Workaround
When sorting by the same mode, we briefly toggle `isLoading` to force a rebuild:

```dart
void sortBy(SortMode mode) async {
  if (mode == state.sortMode) {
    // Force rebuild with loading flash
    emit(state.copyWith(isLoading: true));
    await Future.delayed(const Duration(milliseconds: 120));
    emit(state.copyWith(isLoading: false));
    return;
  }
  // ... sorting logic
}
```

**Why This Works:**
- ✅ **Visual Feedback**: User sees loading indicator
- ✅ **Forces Rebuild**: Even with same data, UI updates
- ✅ **UX Enhancement**: Provides feedback that action occurred
- ✅ **Deterministic**: Consistent behavior across interactions

## Development Commands

### Make Target (if using Makefile)
```makefile
# Add to Makefile
run:
	flutter clean && flutter pub get && flutter run

test:
	flutter test

clean:
	flutter clean
```

### Shell Alias
Add to your `~/.zshrc` or `~/.bashrc`:
```bash
alias frun="flutter clean && flutter pub get && flutter run"
alias ftest="flutter test"
```

## Architecture Notes

- **BLoC Pattern**: State management with `flutter_bloc`
- **Material 3**: Modern design system with `useMaterial3: true`
- **Asset Support**: Hybrid image loading (`asset:` prefix for local, network URLs otherwise)
- **Responsive Design**: Adaptive layouts with proper spacing and typography
- **Test Coverage**: Widget tests covering main user flows

## Dependencies

- `flutter_bloc: ^8.1.6` - State management
- `equatable: ^2.0.5` - Value equality for performance
- `flutter_lints: ^3.0.0` - Code quality (dev dependency)
