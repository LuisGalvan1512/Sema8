import 'package:flutter/material.dart';
import 'views/login_view.dart';

// Paleta de colores utilizada (modo DARK):
// - Fondo principal: #11091A
// - Secundario oscuro: #2F2F4D (inputs, cards, contenedores)
// - Gris azulado: #626970 (textos secundarios)
// - Beige claro: #BAB195 (textos principales)
// - Dorado suave / acento: #E8D18E (botones, íconos, detalles)

const Color primaryBg = Color(0xFF11091A);
const Color secondaryBg = Color(0xFF2F2F4D);
const Color grayBlue = Color(0xFF626970);
const Color beigeLight = Color(0xFFBAB195);
const Color goldAccent = Color(0xFFE8D18E);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab8 - Navegación Visual',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: primaryBg,
        colorScheme: const ColorScheme.dark(
          primary: goldAccent,
          secondary: goldAccent,
          surface: secondaryBg,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryBg,
          foregroundColor: beigeLight,
          elevation: 0,
          centerTitle: true,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: secondaryBg,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          labelStyle: const TextStyle(color: beigeLight),
          hintStyle: const TextStyle(color: grayBlue),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: goldAccent,
            foregroundColor: primaryBg,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(color: beigeLight, fontWeight: FontWeight.bold),
          headlineMedium: TextStyle(color: beigeLight, fontWeight: FontWeight.w600),
          bodyLarge: TextStyle(color: beigeLight),
          bodyMedium: TextStyle(color: beigeLight),
          labelLarge: TextStyle(color: beigeLight),
        ),
      ),
      home: const LoginView(),
    );
  }
}
