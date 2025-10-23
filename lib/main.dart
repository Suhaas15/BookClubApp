import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/book_cubit.dart';
import 'pages/home_page.dart';

/// Constants for app-wide styling
class _AppConstants {
  static const Color lilacSeed = Color(0xFF9B87F5);
  static const Color lightPurpleBackground = Color(0xFFF4EEFF);
}

/// The main entry point of the Book Club application.
///
/// Sets up the MaterialApp with Material 3 design, BLoC provider for state management,
/// and custom theme configuration.
void main() {
  runApp(const BookClubApp());
}

/// The root widget of the Book Club application.
///
/// Configures the MaterialApp with Material 3 design system, custom color scheme,
/// typography, and BLoC provider for state management.
class BookClubApp extends StatelessWidget {
  const BookClubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BookCubit(),
      child: MaterialApp(
        title: 'Book Club',
        theme: ThemeData(
          colorSchemeSeed: _AppConstants.lilacSeed, // lilac seed
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            elevation: 0,
            backgroundColor: _AppConstants.lightPurpleBackground, // very light purple
            foregroundColor: Colors.black87,
          ),
          chipTheme: const ChipThemeData(
            shape: StadiumBorder(),
            side: BorderSide(color: Colors.transparent),
          ),
        ),
        home: const HomePage(),
      ),
    );
  }
}
