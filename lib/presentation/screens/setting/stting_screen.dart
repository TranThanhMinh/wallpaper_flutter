import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wallpaper/data/models/category.dart';
import 'package:wallpaper/l10n/app_localizations.dart';
import 'package:wallpaper/l10n/language_manager.dart';
import 'package:wallpaper/main.dart';
import 'package:wallpaper/utils/util.dart';
import 'package:url_launcher/url_launcher.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return FavouriteScreenState();
  }
}

class FavouriteScreenState extends State<FavouriteScreen> {
  final String appId = 'com.example.app'; 

  Future<void> _openPlayStore() async {
    final Uri playStoreUri = Uri.parse('https://play.google.com/store/apps/details?id=$appId');

    if (!await launchUrl(
      playStoreUri,
      mode: LaunchMode.externalApplication, // mở bằng app ngoài
    )) {
      throw Exception('Không mở được Play Store');
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeManager = Provider.of<ThemeManager>(context);
    bool isDark = themeManager.themeMode == ThemeMode.dark;
    final local = AppLocalizations.of(context);
    final languageManager = Provider.of<LanguageManager>(context);



    return Scaffold(
      // appBar: AppBar(title: const Text("Dark / Light Mode")),
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                height: 50,
                width: double.infinity,
                alignment: Alignment.center,
                color: Colors.green,
                child: Text(
                  local.translate("setting"),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              SwitchListTile(
                title: Text(
                  !isDark
                      ? local.translate("dark_mode")
                      : local.translate("light_mode"),
                  style: TextStyle(fontSize: 15, color: Colors.green),
                ),
                value: isDark,
                onChanged: (value) {
                  isDark = value;
                  themeManager.toggleTheme(value);
                },
                secondary: const Icon(Icons.nightlight),
              ),
              Container(
                margin: EdgeInsets.only(left: 15, right: 15),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.language),
                            SizedBox(width: 10),
                            const SizedBox(width: 10),
                            Text(
                              local.translate("language"),
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 20),
                        ElevatedButton(
                          onPressed: () {
                            languageManager.changeLanguage(
                              languageManager.locale.languageCode == 'en'
                                  ? const Locale('vi')
                                  : const Locale('en'),
                            );
                          },
                          child: Text(
                            local.translate("change_language"),
                            style: TextStyle(fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.share),
                        SizedBox(width: 10),
                        TextButton(
                          onPressed: () {
                            Util.shareLink("share link app");
                          },
                          child: Text(
                            local.translate("share_app"),
                            style: TextStyle(fontSize: 15, color: Colors.green),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.star_half),
                        SizedBox(width: 10),
                        TextButton(
                          onPressed: () {
                            _openPlayStore();
                          },
                          child: Text(
                            local.translate("review_app"),
                            style: TextStyle(fontSize: 15, color: Colors.green),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        Align(
          alignment: AlignmentGeometry.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text("Version: 1.0.0",style: TextStyle(fontStyle: FontStyle.italic),),
          ),
        )
        
        ],
      ),
    );
  }
}
