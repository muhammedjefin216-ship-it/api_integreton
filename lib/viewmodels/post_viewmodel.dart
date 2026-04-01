import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';

class PostViewModel extends ChangeNotifier {
  final ApiService api = ApiService();

  List<Post> posts = [];
  bool isLoading = false;

  Future<void> getPosts(int userId) async {
    isLoading = true;
    notifyListeners();

    posts = await api.fetchPosts(userId);

    isLoading = false;
    notifyListeners();
  }
}