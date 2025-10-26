import 'package:flutter/material.dart';
import 'package:wallpaper/data/models/post.dart';
import 'package:wallpaper/presentation/screens/home/home_view_model.dart';
import 'package:provider/provider.dart';
import 'package:wallpaper/presentation/screens/wallpaper/wallpaper_screen.dart';
import 'package:wallpaper/presentation/widgets/gridviewpost.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return HomeScreenState();
  }
}

class HomeScreenState extends State<HomeScreen> {
  List<Post> posts = [];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final viewModel = Provider.of<HomeViewModel>(context, listen: false);
      viewModel.loadPost();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<HomeViewModel>(context);
    posts = viewModel.posts;
    return Scaffold(
      // appBar: AppBar(title: const Text('WordPress Posts')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: "search",
                filled: true,
                fillColor: Colors.green,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide(
                    color: Colors.green, // viền khi chưa focus
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide(
                    color: Colors.green, // viền khi chưa focus
                    width: 1,
                  ),
                ),
              ),
            ),
          ),
          viewModel.isLoading
              ? Expanded(child: const Center(child: CircularProgressIndicator()))
              : Expanded(
                  child: viewModel.posts.isEmpty
                      ? const Center(child: Text('Không có dữ liệu'))
                      : GridviewPost(posts: viewModel.posts),
                ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => viewModel.loadPost(),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
