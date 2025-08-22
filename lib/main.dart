import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'providers/theme_provider.dart';
import 'pages/home_page.dart';
import 'pages/cart_page.dart';

/// Point d'entrée principal de l'application
void main() {
  runApp(const MyApp());
}

/// Widget racine de l'application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Fournisseur du panier d'achat
        ChangeNotifierProvider(create: (context) => CartProvider()),
        // Fournisseur du thème
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Boutique en ligne',
            debugShowCheckedModeBanner: false,

            // Configuration du thème dynamique
            theme: themeProvider.lightTheme,
            darkTheme: themeProvider.darkTheme,
            themeMode: themeProvider.themeMode,

            // Configuration des routes de navigation
            initialRoute: '/',
            routes: {
              '/': (context) => const HomePage(),
              '/cart': (context) => const CartPage(),
            },
          );
        },
      ),
    );
  }
}
