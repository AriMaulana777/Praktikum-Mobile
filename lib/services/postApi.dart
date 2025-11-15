import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/models/posts.dart';

class PostApi {
  static const String _baseUrl =
      'https://api-post.banjarmasinkota.xyz/api/posts';

  // =============================
  // GET: Ambil semua posts
  // =============================
  Future<List<Post>> fetchPosts() async {
    final response = await http.get(
      Uri.parse(_baseUrl),
      headers: {'Authorization': 'Bearer API_I8BhJnecjpX9WjLRlf2CM3ilqm12Wu3D'},
    );

    print('Fetch Posts Response: ${response.statusCode} – ${response.body}');

    if (response.statusCode == 200) {
      final decodedResponse = jsonDecode(response.body);
      List<dynamic> body;

      // Jika API mengembalikan object
      if (decodedResponse is Map<String, dynamic>) {
        if (decodedResponse.containsKey('data')) {
          body = decodedResponse['data'];
        } else if (decodedResponse.containsKey('posts')) {
          body = decodedResponse['posts'];
        } else if (decodedResponse.containsKey('results')) {
          body = decodedResponse['results'];
        } else {
          throw Exception('Unknown response format: ${response.body}');
        }
      }
      // Jika API langsung list
      else if (decodedResponse is List) {
        body = decodedResponse;
      }
      // Format tidak dikenal
      else {
        throw Exception('Invalid response format: ${response.body}');
      }

      return body.map((json) => Post.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load posts. Status: ${response.statusCode}');
    }
  }

  // =============================
  // POST: Tambah post baru
  // =============================
  Future<Post> createPost(Post post) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer API_I8BhJnecjpX9WjLRlf2CM3ilqm12Wu3D',
      },
      body: jsonEncode(post.toJson()),
    );

    print('Create Response: ${response.statusCode} – ${response.body}');

    if (response.statusCode == 201 || response.statusCode == 200) {
      final decodedResponse = jsonDecode(response.body);

      if (decodedResponse is Map<String, dynamic>) {
        if (decodedResponse.containsKey('data')) {
          return Post.fromJson(decodedResponse['data']);
        } else if (decodedResponse.containsKey('post')) {
          return Post.fromJson(decodedResponse['post']);
        } else {
          return Post.fromJson(decodedResponse);
        }
      } else {
        throw Exception('Invalid response format: ${response.body}');
      }
    } else {
      throw Exception(
        'Failed to create post. Status: ${response.statusCode} – Body: ${response.body}',
      );
    }
  }

  // =============================
  // PUT: Update post
  // =============================
  Future<Post> updatePost(Post post) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/${post.id}'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer API_I8BhJnecjpX9WjLRlf2CM3ilqm12Wu3D',
      },
      body: jsonEncode(post.toJson()),
    );

    print('Update Response: ${response.statusCode} – ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 201) {
      final decodedResponse = jsonDecode(response.body);

      if (decodedResponse is Map<String, dynamic>) {
        if (decodedResponse.containsKey('data')) {
          return Post.fromJson(decodedResponse['data']);
        } else if (decodedResponse.containsKey('post')) {
          return Post.fromJson(decodedResponse['post']);
        } else {
          return Post.fromJson(decodedResponse);
        }
      } else {
        throw Exception('Invalid response format: ${response.body}');
      }
    } else {
      throw Exception(
        'Failed to update post. Status: ${response.statusCode} – Body: ${response.body}',
      );
    }
  }

  // =============================
  // DELETE: Hapus post
  // =============================
  Future<void> deletePost(int id) async {
    final response = await http.delete(
      Uri.parse('$_baseUrl/$id'),
      headers: {'Authorization': 'Bearer <apiKey anda>'},
    );

    print('Delete Response: ${response.statusCode}');

    if (response.statusCode != 200) {
      throw Exception('Failed to delete post. Status: ${response.statusCode}');
    }
  }
}
