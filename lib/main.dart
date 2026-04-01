import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'viewmodels/user_viewmodel.dart';
import 'viewmodels/post_viewmodel.dart';
import 'views/user_list_screen.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserViewModel()),
        ChangeNotifierProvider(create: (_) => PostViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "MVVM API App",
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home:  UserListScreen(),
      ),
    );
  }
}