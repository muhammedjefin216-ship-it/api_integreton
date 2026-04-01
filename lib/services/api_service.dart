import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';
import '../models/post_model.dart';

class ApiService {
  final String baseUrl = "https://jsonplaceholder.typicode.com";

  Future<List<User>> fetchUsers() async {
    final response = await http.get(Uri.parse("$baseUrl/users"));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => User.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load users");
    }
  }

  Future<List<Post>> fetchPosts(int userId) async {
    final response = await http.get(
      Uri.parse("$baseUrl/posts?userId=$userId"),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => Post.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load posts");
    }
  }

  Future<void> addPost(String title, String body, int userId) async {
    final response = await http.post(
      Uri.parse("$baseUrl/posts"),
      body: jsonEncode({
        "title": title,
        "body": body,
        "userId": userId,
      }),
      headers: {"Content-Type": "application/json"},
    );

    if (response.statusCode != 201) {
      throw Exception("Failed to add post");
    }
  }
}