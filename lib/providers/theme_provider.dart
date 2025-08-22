import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider gérant le thème de l'application (clair/sombre)
class ThemeProvider with ChangeNotifier {
  /// Thème actuel de l'application
  ThemeMode _themeMode = ThemeMode.system;

  /// Getter pour le thème actuel
  ThemeMode get themeMode => _themeMode;

  /// Getter pour vérifier si le mode sombre est actif
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  /// Getter pour vérifier si le mode clair est actif
  bool get isLightMode => _themeMode == ThemeMode.light;

  /// Getter pour vérifier si le thème système est utilisé
  bool get isSystemMode => _themeMode == ThemeMode.system;

  /// Constructeur qui charge le thème sauvegardé
  ThemeProvider() {
    _loadThemeFromPrefs();
  }

  /// Charge le thème depuis les préférences partagées
  Future<void> _loadThemeFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final themeString = prefs.getString('theme_mode') ?? 'system';

      switch (themeString) {
        case 'light':
          _themeMode = ThemeMode.light;
          break;
        case 'dark':
          _themeMode = ThemeMode.dark;
          break;
        default:
          _themeMode = ThemeMode.system;
      }
      notifyListeners();
    } catch (e) {
      // En cas d'erreur, utiliser le thème système par défaut
      _themeMode = ThemeMode.system;
    }
  }

  /// Sauvegarde le thème dans les préférences partagées
  Future<void> _saveThemeToPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String themeString;

      switch (_themeMode) {
        case ThemeMode.light:
          themeString = 'light';
          break;
        case ThemeMode.dark:
          themeString = 'dark';
          break;
        default:
          themeString = 'system';
      }

      await prefs.setString('theme_mode', themeString);
    } catch (e) {
      // Ignorer les erreurs de sauvegarde
    }
  }

  /// Change le thème vers le mode clair
  Future<void> setLightMode() async {
    _themeMode = ThemeMode.light;
    await _saveThemeToPrefs();
    notifyListeners();
  }

  /// Change le thème vers le mode sombre
  Future<void> setDarkMode() async {
    _themeMode = ThemeMode.dark;
    await _saveThemeToPrefs();
    notifyListeners();
  }

  /// Change le thème vers le mode système
  Future<void> setSystemMode() async {
    _themeMode = ThemeMode.system;
    await _saveThemeToPrefs();
    notifyListeners();
  }

  /// Toggle entre mode clair et sombre
  Future<void> toggleTheme() async {
    if (_themeMode == ThemeMode.light) {
      await setDarkMode();
    } else if (_themeMode == ThemeMode.dark) {
      await setLightMode();
    } else {
      // Si c'est le mode système, basculer vers le mode clair
      await setLightMode();
    }
  }

  /// Obtient le thème clair - Version élégante et cohérente
  ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primarySwatch: Colors.blue,
      primaryColor: Colors.blue[600],

      // Configuration des cartes - Couleurs claires élégantes
      cardTheme: CardTheme(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: Colors.white,
        shadowColor: Colors.black.withValues(alpha: 0.1),
      ),

      // Configuration des boutons - Style moderne clair
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: Colors.blue[600],
          foregroundColor: Colors.white,
        ),
      ),

      // Configuration de l'AppBar - Apparence premium claire
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),

      // Configuration des icônes - Couleurs adaptées au mode clair
      iconTheme: const IconThemeData(
        size: 24,
        color: Colors.black87,
      ),

      // Configuration des textes - Hiérarchie claire en mode clair
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: Colors.black87,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: Colors.black87,
        ),
      ),

      // Configuration du scaffold - Fond clair élégant
      scaffoldBackgroundColor:
          const Color(0xFFFAFAFA), // Blanc cassé très subtil

      // Configuration des couleurs - Palette claire cohérente
      colorScheme: ColorScheme.light(
        primary: Colors.blue[600]!,
        secondary: Colors.blue[400]!,
        surface: Colors.white,
        surfaceContainerHighest: const Color(0xFFF5F5F5),
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: Colors.black87,
        outline: const Color(0xFFE0E0E0),
        outlineVariant: const Color(0xFFEEEEEE),
        shadow: Colors.black.withValues(alpha: 0.1),
        scrim: Colors.black.withValues(alpha: 0.05),
        inverseSurface: Colors.black87,
        onInverseSurface: Colors.white,
        inversePrimary: Colors.white,
        tertiary: const Color(0xFF4CAF50),
        onTertiary: Colors.white,
      ),

      // Configuration des couleurs de base
      primaryColorLight: Colors.blue[400],
      primaryColorDark: Colors.blue[800],
      canvasColor: const Color(0xFFFAFAFA),
      shadowColor: Colors.black.withValues(alpha: 0.1),
      dividerColor: const Color(0xFFE0E0E0),
      focusColor: Colors.blue[600]!.withValues(alpha: 0.2),
      hoverColor: Colors.blue[600]!.withValues(alpha: 0.1),
      highlightColor: Colors.blue[600]!.withValues(alpha: 0.3),
      splashColor: Colors.blue[600]!.withValues(alpha: 0.2),
      unselectedWidgetColor: Colors.black54,
      disabledColor: Colors.black38,
      buttonTheme: ButtonThemeData(
        buttonColor: Colors.blue[600],
        disabledColor: Colors.black38,
        focusColor: Colors.blue[600]!.withValues(alpha: 0.2),
        hoverColor: Colors.blue[600]!.withValues(alpha: 0.1),
        highlightColor: Colors.blue[600]!.withValues(alpha: 0.3),
        splashColor: Colors.blue[600]!.withValues(alpha: 0.2),
        colorScheme: ColorScheme.light(
          primary: Colors.blue[600]!,
          secondary: Colors.blue[400]!,
          surface: Colors.white,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: Colors.black87,
        ),
      ),
    );
  }

  /// Obtient le thème sombre - Version élégante et cohérente
  ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primarySwatch: Colors.blue,
      primaryColor: Colors.blue[400],

      // Configuration des cartes - Couleurs sombres élégantes
      cardTheme: CardTheme(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: const Color(0xFF1E1E1E), // Gris très sombre élégant
        shadowColor: Colors.black.withValues(alpha: 0.3),
      ),

      // Configuration des boutons - Style moderne sombre
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: const Color(0xFF2D2D2D),
          foregroundColor: Colors.white,
        ),
      ),

      // Configuration de l'AppBar - Apparence premium sombre
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        backgroundColor: const Color(0xFF121212), // Noir profond élégant
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),

      // Configuration des icônes - Couleurs adaptées au mode sombre
      iconTheme: const IconThemeData(
        size: 24,
        color: Colors.white,
      ),

      // Configuration des textes - Hiérarchie claire en mode sombre
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: Colors.white,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: Colors.white70,
        ),
      ),

      // Configuration du scaffold - Fond sombre élégant
      scaffoldBackgroundColor: const Color(0xFF0A0A0A), // Noir très profond

      // Configuration des couleurs - Palette sombre cohérente
      colorScheme: ColorScheme.dark(
        primary: const Color(0xFF64B5F6), // Bleu clair élégant
        secondary: const Color(0xFF90CAF9), // Bleu plus clair
        surface: const Color(0xFF1E1E1E), // Gris très sombre
        onPrimary: const Color(0xFF0A0A0A), // Noir sur bleu
        onSecondary: const Color(0xFF0A0A0A), // Noir sur bleu clair
        onSurface: Colors.white, // Blanc sur gris sombre
        outline: const Color(0xFF424242), // Gris pour bordures
        outlineVariant:
            const Color(0xFF616161), // Gris plus clair pour bordures
        shadow: Colors.black.withValues(alpha: 0.5), // Ombres plus prononcées
        scrim: Colors.black.withValues(alpha: 0.3), // Overlay sombre
        inverseSurface: Colors.white, // Surface inverse
        onInverseSurface: const Color(0xFF0A0A0A), // Texte sur surface inverse
        inversePrimary: const Color(0xFF1976D2), // Couleur primaire inverse
        tertiary: const Color(0xFF81C784), // Vert pour accents
        onTertiary: const Color(0xFF0A0A0A), // Texte sur vert
      ),

      // Configuration des couleurs de base
      primaryColorLight: const Color(0xFF90CAF9),
      primaryColorDark: const Color(0xFF1976D2),
      canvasColor: const Color(0xFF0A0A0A),
      shadowColor: Colors.black.withValues(alpha: 0.5),
      dividerColor: const Color(0xFF424242),
      focusColor: const Color(0xFF64B5F6).withValues(alpha: 0.2),
      hoverColor: const Color(0xFF64B5F6).withValues(alpha: 0.1),
      highlightColor: const Color(0xFF64B5F6).withValues(alpha: 0.3),
      splashColor: const Color(0xFF64B5F6).withValues(alpha: 0.2),
      unselectedWidgetColor: Colors.white54,
      disabledColor: Colors.white38,
      buttonTheme: ButtonThemeData(
        buttonColor: const Color(0xFF2D2D2D),
        disabledColor: Colors.white38,
        focusColor: const Color(0xFF64B5F6).withValues(alpha: 0.2),
        hoverColor: const Color(0xFF64B5F6).withValues(alpha: 0.1),
        highlightColor: const Color(0xFF64B5F6).withValues(alpha: 0.3),
        splashColor: const Color(0xFF64B5F6).withValues(alpha: 0.2),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF64B5F6),
          secondary: Color(0xFF90CAF9),
          surface: Color(0xFF1E1E1E),
          onPrimary: Color(0xFF0A0A0A),
          onSecondary: Color(0xFF0A0A0A),
          onSurface: Colors.white,
        ),
      ),
    );
  }
}
