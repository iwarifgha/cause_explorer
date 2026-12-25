import 'package:material_ui/material_ui.dart';

const forest = Color(0xFF00452A);
const forest2 = Color(0xFF1B5E3F);
const terracotta = Color(0xFF974818);
const canvas = Color(0xFFF4FBF6);
const ink = Color(0xFF161D1A);
const muted = Color(0xFF66716A);
const line = Color(0xFFDBE5DC);

ThemeData get kindredTheme => ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: canvas,
  colorScheme: ColorScheme.fromSeed(
    seedColor: forest,
    primary: forest,
    surface: canvas,
  ),
  fontFamily: 'Instrument Sans',
  textTheme: const TextTheme(
    titleLarge: TextStyle(
      fontFamily: 'Plus Jakarta Sans',
      fontWeight: FontWeight.w700,
      color: ink,
    ),
    headlineSmall: TextStyle(
      fontFamily: 'Plus Jakarta Sans',
      fontWeight: FontWeight.w700,
      color: ink,
    ),
    titleMedium: TextStyle(fontWeight: FontWeight.w600, color: ink),
    bodyMedium: TextStyle(color: ink, height: 1.45),
  ),
);
