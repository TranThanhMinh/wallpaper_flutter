import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wallpaper/l10n/app_localizations.dart';
import 'package:wallpaper/l10n/language_manager.dart';
import 'package:wallpaper/presentation/screens/categoryposts/category_posts_view_model.dart';
import 'package:wallpaper/presentation/screens/home/home_view_model.dart';
import 'package:wallpaper/presentation/screens/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final themeMode = await ThemeManager.loadTheme(); // 🔹 Load theme trước khi chạy app
  final locale = await LanguageManager.loadLocale();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
        ChangeNotifierProvider(create: (_) => CategoryPostsViewModel()),
        ChangeNotifierProvider(create: (_) => ThemeManager(themeMode)), // thêm Theme provider
          ChangeNotifierProvider(create: (_) => LanguageManager(locale)),
      ],
      child: const MyApp(),
    ),
  );
}

/// 🌙 Theme Manager
class ThemeManager extends ChangeNotifier {
  ThemeMode _themeMode;
  ThemeManager(this._themeMode);

  ThemeMode get themeMode => _themeMode;

  void toggleTheme(bool isDark) async {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('themeMode', _themeMode.name);
  }

  static Future<ThemeMode> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final theme = prefs.getString('themeMode');
    if (theme == 'dark') return ThemeMode.dark;
    if (theme == 'light') return ThemeMode.light;
    return ThemeMode.system;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeManager = Provider.of<ThemeManager>(context);
  final languageManager = Provider.of<LanguageManager>(context);
  
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
          // Đa ngôn ngữ
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'), // English
        Locale('vi'), // Vietnamese
      ],
      locale: languageManager.locale,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: themeManager.themeMode,
      home: const SplashScreen(),
    );
  }
}

/// Ví dụ màn hình có nút chuyển Dark / Light Mode
class ThemeToggleScreen extends StatelessWidget {
  const ThemeToggleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeManager = Provider.of<ThemeManager>(context);
    final isDark = themeManager.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(title: const Text("Dark / Light Mode")),
      body: Center(
        child: SwitchListTile(
          title: Text(isDark ? "Dark Mode" : "Light Mode"),
          value: isDark,
          onChanged: (value) {
            themeManager.toggleTheme(value);
          },
        ),
      ),
    );
  }
}
