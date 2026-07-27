import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:window_manager/window_manager.dart';
import 'controllers/auth_controller.dart';
import 'controllers/cart_controller.dart';
import 'controllers/employee_controller.dart';
import 'controllers/product_controller.dart';
import 'controllers/returns_controller.dart';
import 'controllers/sales_controller.dart';
import 'controllers/settings_controller.dart';
import 'l10n/generated/app_localizations.dart';
import 'services/app_database.dart';
import 'views/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux ||
          defaultTargetPlatform == TargetPlatform.macOS)) {
    await windowManager.ensureInitialized();

    const windowOptions = WindowOptions(
      size: Size(1133, 700),
      minimumSize: Size(1133, 700),
      maximumSize: Size(1133, 700),
      center: true,
    );

    windowManager.waitUntilReadyToShow(windowOptions);
  }

  runApp(const PosApp());
}

class PosApp extends StatelessWidget {
  const PosApp({super.key});

  @override
  Widget build(BuildContext context) {
    final database = AppDatabase.instance;

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ProductController(database)..loadProducts(),
        ),
        ChangeNotifierProvider(create: (_) => CartController(database)),
        ChangeNotifierProvider(
          create: (_) => SalesController(database)..loadSales(),
        ),
        ChangeNotifierProvider(
          create: (_) => ReturnsController(database)..loadReturns(),
        ),
        ChangeNotifierProvider(
          create: (_) => EmployeeController(database)..loadEmployees(),
        ),
        ChangeNotifierProvider(create: (_) => AuthController(database)),
        ChangeNotifierProvider(create: (_) => SettingsController()),
      ],
      child: Consumer<SettingsController>(
        builder: (context, settings, child) {
          final lightTheme = _buildTheme(Brightness.light, settings);
          final darkTheme = _buildTheme(Brightness.dark, settings);

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Codra Solutions',
            locale: settings.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.linear(settings.textScaleFactor),
                ),
                child: Directionality(
                  textDirection: settings.language == AppLanguage.arabic
                      ? TextDirection.rtl
                      : TextDirection.ltr,
                  child: child!,
                ),
              );
            },
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: settings.themeMode,
            home: const SplashScreen(),
          );
        },
      ),
    );
  }

  ThemeData _buildTheme(Brightness brightness, SettingsController settings) {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF147DEB),
      primary: const Color(0xFF213F91),
      secondary: const Color(0xFF147DEB),
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: brightness == Brightness.dark
          ? const Color(0xFF0F172A)
          : const Color(0xFFF1F5F9),
      appBarTheme: const AppBarTheme(centerTitle: false),
      cardTheme: const CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
    );
  }
}
