import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:wallpaper/data/models/post.dart';
import 'package:wallpaper_manager_plus/wallpaper_manager_plus.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:share_plus/share_plus.dart';

class WallpaperScreen extends StatefulWidget {
  final List<Post> posts;
  final int index;

  const WallpaperScreen({super.key, required this.posts, required this.index});

  @override
  State<WallpaperScreen> createState() => _WallpaperScreenState();
}

class _WallpaperScreenState extends State<WallpaperScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.8);
  int _currentPage = 0;
  late List<Post> postsList;

  @override
  void initState() {
    super.initState();
    postsList = widget.posts;
    _currentPage = widget.index;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Delay để chắc chắn PageView đã layout xong
      //   await Future.delayed(const Duration(milliseconds: 50));
      if (_pageController.hasClients) {
        _pageController.jumpToPage(_currentPage);
      }
      setState(() {});
    });
  }

  void shareImage(String url) {
  Share.share('Share image: $url');
}


  Future<bool> setWallpaperFromUrl(int screen) async {
    final String url = postsList[_currentPage].featuredImage;
    try {
      final response = await http.get(Uri.parse(url));
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/temp_wallpaper.jpg');
      await file.writeAsBytes(response.bodyBytes);

      debugPrint("File path: ${file.path}, size: ${file.lengthSync()} bytes");

      final manager = WallpaperManagerPlus();
      String? result = await manager.setWallpaper(file, screen);

      debugPrint("Plugin result: $result");
      Fluttertoast.showToast(
        msg: "Wallpaper set successfully!",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.black87,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      return true;
    } catch (e) {
      debugPrint("Error setting wallpaper: $e");
      Fluttertoast.showToast(
        msg: "Failed to set wallpaper",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.redAccent,
        textColor: Colors.white,
      );
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: Text(
          postsList[_currentPage].title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Stack(
        children: [
          /// 🔹 Ảnh nền mờ
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: Image.network(
                postsList[_currentPage].featuredImage,
                key: ValueKey(_currentPage),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(color: Colors.black.withOpacity(0.4)),

          /// 🔹 PageView chính
          PageView.builder(
            controller: _pageController,
            itemCount: postsList.length,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (context, index) {
              return AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) {
                  double value = 1.0;
                  if (_pageController.position.haveDimensions) {
                    value = _pageController.page! - index;
                    value = (1 - (value.abs() * 0.2)).clamp(0.8, 1.0);
                  }
                  return Center(
                    child: Transform.scale(
                      scale: value,
                      child: Padding(
                        // ✅ Dùng Padding cân giữa trên–dưới
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 30,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(25),
                          child: AspectRatio(
                            // ✅ Giữ tỉ lệ ảnh, tránh bị lệch trên dưới
                            aspectRatio: 9 / 16,
                            child: Image.network(
                              postsList[index].featuredImage,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),

          /// 🔹 Nút FloatingActionButton
          Positioned(
            bottom: bottomPadding + 20,
            right: 40,
            child: SpeedDial(
              icon: Icons.add,
              activeIcon: Icons.close,
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              spaceBetweenChildren: 8,
              overlayColor: Colors.transparent, // hoàn toàn trong suốt
              overlayOpacity: 0.0,
              spacing: 10,
              children: [
                SpeedDialChild(
                  child: const Icon(Icons.wallpaper),
                  label: 'Set Wallpaper',
                  backgroundColor: Colors.blue,
                  onTap: () => {
                    //setWallpaperFromUrl(postsList[_currentPage].featuredImage),
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: Colors.white,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (context) => SizedBox(
                        height: 150,
                        child: Center(
                          child: Column(
                            children: [
                              Container(
                                width: double.infinity,
                                child: TextButton(
                                  onPressed: () async {
                                    final navigator = Navigator.of(context);
                                    final success = await setWallpaperFromUrl(
                                      WallpaperManagerPlus.homeScreen,
                                    );
                                    if (success == true) {
                                      navigator.pop();
                                    }
                                  },
                                  style: TextButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(5),
                                    ),
                                  ),
                                  child: Text(
                                    "Màn hình chờ",
                                    style: TextStyle(color: Colors.green),
                                  ),
                                ),
                              ),
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.all(5.0),
                                child: TextButton(
                                  onPressed: () async {
                                    final navigator = Navigator.of(context);
                                    final success = await setWallpaperFromUrl(
                                      WallpaperManagerPlus.lockScreen,
                                    );
                                    if (success == true) {
                                      navigator.pop();
                                    }
                                  },
                                  style: TextButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(5),
                                    ),
                                  ),
                                  child: Text(
                                    "Màn hình khoá",
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  },
                ),
                // SpeedDialChild(
                //   child: const Icon(Icons.download),
                //   label: 'Download',
                //   backgroundColor: Colors.orange,
                //   onTap: () => debugPrint('Download pressed'),
                // ),
                SpeedDialChild(
                  child: const Icon(Icons.share),
                  label: 'Share',
                  backgroundColor: Colors.purple,
                  onTap: () => shareImage( postsList[_currentPage].featuredImage),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
