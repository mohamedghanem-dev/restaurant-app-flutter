import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/theme/app_theme.dart';
import 'screens/main_shell.dart';
import 'state/app_state.dart';

void main() {
  runApp(const NezakRestaurantApp());
}

class NezakRestaurantApp extends StatefulWidget {
  const NezakRestaurantApp({super.key});

  @override
  State<NezakRestaurantApp> createState() => _NezakRestaurantAppState();
}

class _NezakRestaurantAppState extends State<NezakRestaurantApp> {
  final AppState _appState = AppState();

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      state: _appState,
      child: MaterialApp(
        title: 'NEZAK - النيزك',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        locale: const Locale('ar'),
        supportedLocales: const [
          Locale('ar'),
          Locale('en'),
        ],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: const MainShell(),
      ),
    );
  }
}
