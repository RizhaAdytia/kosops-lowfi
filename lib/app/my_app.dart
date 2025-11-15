import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tes/app/app_router.dart';
import 'package:tes/l10n/app_localizations.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // --- Low-Fidelity Theme ---
    // A single, simple theme to enforce the wireframe look.
    final lowFidelityTheme = ThemeData(
      useMaterial3: true,
      primaryColor: Colors.grey[300],
      scaffoldBackgroundColor: Colors.white,
      // Define a grayscale color scheme
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.grey,
        brightness: Brightness.light,
        primary: Colors.grey[400]!,
        onPrimary: Colors.black,
        secondary: Colors.grey[300]!,
        onSecondary: Colors.black,
        background: Colors.white,
        surface: Colors.grey[200]!,
        onSurface: Colors.black87,
        error: Colors.red.shade300,
        onError: Colors.black,
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.grey[300],
        foregroundColor: Colors.black87,
      ),
      // Placeholder style for input fields
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.grey[200],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        hintStyle: TextStyle(color: Colors.grey[500]),
      ),
      // Placeholder style for buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey[400],
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      // Placeholder style for cards
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.grey[100],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
      ),
      // Placeholder style for text
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: Colors.black87),
        displayMedium: TextStyle(color: Colors.black87),
        displaySmall: TextStyle(color: Colors.black87),
        headlineLarge: TextStyle(color: Colors.black87),
        headlineMedium: TextStyle(color: Colors.black87),
        headlineSmall: TextStyle(color: Colors.black87),
        titleLarge: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        titleMedium: TextStyle(color: Colors.black54),
        titleSmall: TextStyle(color: Colors.black54),
        bodyLarge: TextStyle(color: Colors.black87),
        bodyMedium: TextStyle(color: Colors.black54),
        bodySmall: TextStyle(color: Colors.black45),
        labelLarge: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        labelMedium: TextStyle(color: Colors.black54),
        labelSmall: TextStyle(color: Colors.black45),
      ),
    );

    return ResponsiveSizer(
      builder: (context, orientation, screenType) {
        return MaterialApp.router(
          routerConfig: appRouter,
          debugShowCheckedModeBanner: false,
          title: 'Aplikasi Kost (Low-Fidelity)',
          theme: lowFidelityTheme,
          darkTheme: lowFidelityTheme, // Use the same theme for dark mode
          themeMode: ThemeMode.light, // Force light mode
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('id', ''), // Indonesian
            Locale('en', ''), // English
          ],
          locale: const Locale('id', ''), // Default to Indonesian
        );
      },
    );
  }
}