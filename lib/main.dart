import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'screens/home_screen.dart';
import 'providers/favorite_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      // ✅ AJOUTE 'zh' ICI pour que le bouton Chinois fonctionne
      supportedLocales: const [
        Locale('en'),
        Locale('fr'),
        Locale('zh')
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('fr'),
      // Utilise child pour envelopper le Provider
      child: ChangeNotifierProvider(
        create: (_) => FavoriteProvider(),
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ✅ Indique à Flutter d'utiliser les traductions d'EasyLocalization
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,

      // ✅ CETTE LIGNE EST LA PLUS IMPORTANTE :
      // Elle lie la langue de l'interface au choix de l'utilisateur
      locale: context.locale,

      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}