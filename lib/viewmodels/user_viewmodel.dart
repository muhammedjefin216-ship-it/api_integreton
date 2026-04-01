import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class UserViewModel extends ChangeNotifier {
  final ApiService api = ApiService();

  List<User> users = [];
  bool isLoading = false;

  Future<void> getUsers() async {
    isLoading = true;
    notifyListeners();

    try {
      users = await api.fetchUsers();
    } catch (e) {
      print(e);
    }

    isLoading = false;
    notifyListeners();
  }
}