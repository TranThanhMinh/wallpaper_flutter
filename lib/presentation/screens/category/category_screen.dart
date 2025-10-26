import 'package:flutter/material.dart';
import 'package:wallpaper/data/models/category.dart';
import 'package:wallpaper/l10n/app_localizations.dart';
import 'package:wallpaper/presentation/screens/categoryposts/category_posts_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return CategoryScreenState();
  }
}

class CategoryScreenState extends State<CategoryScreen> {
  List<Category> listCategory = [];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        listCategory.add(
          Category(
            10,
            "Animal",
            "https://raw.githubusercontent.com/solodroidev/content/uploads/images/wordpress/wallpaper/category/animal.jpg",
          ),
        );
        listCategory.add(
          Category(
            11,
            "Car",
            "https://raw.githubusercontent.com/solodroidev/content/uploads/images/wordpress/wallpaper/category/car.jpg",
          ),
        );
        listCategory.add(
          Category(
            12,
            "Fantasy",
            "https://raw.githubusercontent.com/solodroidev/content/uploads/images/wordpress/wallpaper/category/fantasy.jpg",
          ),
        );
        listCategory.add(
          Category(
            13,
            "Flower",
            "https://raw.githubusercontent.com/solodroidev/content/uploads/images/wordpress/wallpaper/category/flower.jpg",
          ),
        );
        listCategory.add(
          Category(
            14,
            "Holiday",
            "https://raw.githubusercontent.com/solodroidev/content/uploads/images/wordpress/wallpaper/category/holiday.jpg",
          ),
        );
        listCategory.add(
          Category(
            2,
            "Nature",
            "https://raw.githubusercontent.com/solodroidev/content/uploads/images/wordpress/wallpaper/category/nature.jpg",
          ),
        );
        listCategory.add(
          Category(
            3,
            "Space",
            "https://raw.githubusercontent.com/solodroidev/content/uploads/images/wordpress/wallpaper/category/space.jpg",
          ),
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
      final local = AppLocalizations.of(context);
    return Column(
      children: [
        Container(
          height: 50,
          width: double.infinity,
          alignment: Alignment.center,
          color: Colors.green,
          child: Text(
            local.translate("category"),
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            childAspectRatio: 1,
            children: List.generate(listCategory.length, (index) {
              final item = listCategory[index];
              return GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        CategoryPostsScreen(category: item.name),
                  ),
                ),
                child: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey[200],
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Stack(
                    children: [
                      CachedNetworkImage(
                        imageUrl: item.image,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        placeholder: (context, url) => const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.broken_image),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: double.infinity,
                          color: Colors.black54,
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 13.0,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
