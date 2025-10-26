import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wallpaper/data/models/post.dart';
import 'package:wallpaper/presentation/screens/categoryposts/category_posts_view_model.dart';
import 'package:wallpaper/presentation/widgets/gridviewpost.dart';

class CategoryPostsScreen extends StatefulWidget {
  final String category;
  const CategoryPostsScreen({super.key, required this.category});

  @override
  State<StatefulWidget> createState() {
    return CategoryPostsScreenState();
  }
}

class CategoryPostsScreenState extends State<CategoryPostsScreen> {
  List<Post> list = [];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final viewModel = Provider.of<CategoryPostsViewModel>(
        context,
        listen: false,
      );
      viewModel.getCategoryPosts(category: widget.category);
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<CategoryPostsViewModel>(context);
    list = viewModel.list;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title:Text( widget.category),backgroundColor:Colors.green  ,),
        body: viewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : viewModel.list.isEmpty
          ? const Center(child: Text('Không có dữ liệu'))
          : GridviewPost(posts: viewModel.list),
      )
    );
  }
}
