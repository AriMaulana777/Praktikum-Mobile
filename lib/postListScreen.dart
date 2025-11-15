import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/posts.dart';
import 'package:flutter_application_1/services/postApi.dart';
import 'package:flutter_application_1/postForm.dart';

class PostListScreen extends StatefulWidget {
  const PostListScreen({super.key});

  @override
  State<PostListScreen> createState() => _PostListScreenState();
}

class _PostListScreenState extends State<PostListScreen> {
  late Future<List<Post>> futurePosts;
  final postAPI = PostApi();

  @override
  void initState() {
    super.initState();
    futurePosts = postAPI.fetchPosts();
  }

  void _refreshPosts() {
    setState(() {
      futurePosts = postAPI.fetchPosts();
    });
  }

  Future<void> _deletePost(int id) async {
    await postAPI.deletePost(id);
    _refreshPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Post List"),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _refreshPosts),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PostForm()),
          );
          if (result == true) _refreshPosts();
        },
        child: const Icon(Icons.add),
      ),

      body: FutureBuilder<List<Post>>(
        future: futurePosts,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final posts = snapshot.data!;

          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final p = posts[index];

              return Card(
                child: ListTile(
                  title: Text(p.title),
                  subtitle: Text(p.body),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Edit
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PostForm(post: p),
                            ),
                          );
                          if (result == true) _refreshPosts();
                        },
                      ),

                      // Delete
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deletePost(p.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
