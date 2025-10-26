import 'package:flutter/material.dart';
import 'package:wallpaper/l10n/app_localizations.dart';
import 'package:wallpaper/main.dart';
import 'package:wallpaper/presentation/screens/category/category_screen.dart';
import 'package:wallpaper/presentation/screens/setting/stting_screen.dart';
import 'package:wallpaper/presentation/screens/home/home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return MainScreenState();
  }
}

class MainScreenState extends State<MainScreen> {
  final PageController _pageController = PageController();
  int _selectedIndex = 0; // index đang chọn

  void _onItemTapped(int index) {
    _pageController.jumpToPage(index);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context);
    final home = local.translate("home");
    final category = local.translate("category");
    final setting = local.translate("setting");
    return SafeArea(
      child: Scaffold(
        body: PageView(
          controller: _pageController,

          onPageChanged: (index) => setState(() => _selectedIndex = index),
          children: const [HomeScreen(), CategoryScreen(), FavouriteScreen()],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.grey,
          onTap: _onItemTapped,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: home),
            BottomNavigationBarItem(
              icon: Icon(Icons.category),
              label: category,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: setting,
            ),
          ],
        ),
      ),
    );
  }
}
