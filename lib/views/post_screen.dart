import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/post_viewmodel.dart';

class PostScreen extends StatefulWidget {
  final int userId;

  const PostScreen({super.key, required this.userId});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController bodyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<PostViewModel>(
        context,
        listen: false,
      ).getPosts(widget.userId),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<PostViewModel>(context);

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 245, 245, 245),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        title: Text(
          "Posts",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Container(color: Color(0xFFE0E0E0), height: 1),
        ),
      ),

      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: EdgeInsets.fromLTRB(16, 16, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: titleController,
                  style: TextStyle(fontSize: 14),
                  decoration: InputDecoration(
                    labelText: "Title",
                    labelStyle: TextStyle(fontSize: 13, color: Colors.grey),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Color(0xFFDDDDDD)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Color(0xFFDDDDDD)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: Color(0xFF378ADD),
                        width: 1.5,
                      ),
                    ),
                    filled: true,
                    fillColor: Color(0xFFFAFAFA),
                  ),
                ),

                SizedBox(height: 12),

                TextField(
                  controller: bodyController,
                  maxLines: 3,
                  style: TextStyle(fontSize: 14),
                  decoration: InputDecoration(
                    labelText: "Body",
                    labelStyle: TextStyle(fontSize: 13, color: Colors.grey),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Color(0xFFDDDDDD)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Color(0xFFDDDDDD)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: Color(0xFF378ADD),
                        width: 1.5,
                      ),
                    ),
                    filled: true,
                    fillColor: Color(0xFFFAFAFA),
                  ),
                ),

                SizedBox(height: 14),

                SizedBox(
                  height: 44,
                  child: ElevatedButton(
                    onPressed: () async {
                      await vm.api.addPost(
                        titleController.text,
                        bodyController.text,
                        widget.userId,
                      );
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Post added successfully",
                            style: TextStyle(color:Color.fromARGB(255, 20, 195, 26)),
                            ),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor: Color(0xFF2C2C2A),
                          ),
                        );
                      }
                      titleController.clear();
                      bodyController.clear();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF378ADD),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      "Add Post",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),

          if (vm.isLoading)
            Expanded(
              child: Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF378ADD),
                  strokeWidth: 2.5,
                ),
              ),
            )
          else if (vm.posts.isEmpty)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.article_outlined,
                      size: 48,
                      color: Color(0xFFBBBBBB),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "No posts yet",
                      style: TextStyle(fontSize: 15, color: Color(0xFFAAAAAA)),
                    ),
                  ],
                ),
              ),
            )
          else
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                itemCount: vm.posts.length,
                itemBuilder: (context, index) {
                  final post = vm.posts[index];

                  return Container(
                    margin: EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Color(0xFFEEEEEE), width: 0.5),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xFFE6F1FB),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "Post #${post.id}",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF0C447C),
                              ),
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            post.title,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                              height: 1.3,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            post.body,
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF888780),
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
