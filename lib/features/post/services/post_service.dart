import '../../../core/network/api_client.dart';
import '../../../core/network/api_endpoints.dart';
import '../models/post.dart';

// GET, POST, PUT, PATCH, DELETE সবকিছুর উদাহরণ
class PostService {
  final ApiClient _api;

  PostService(this._api);

  // GET: সব post (চাইলে userId দিয়ে filter: /posts?userId=1)
  Future<List<Post>> getPosts({int? userId}) {
    return _api.get(
      ApiEndpoints.posts,
      queryParameters: userId == null ? null : {'userId': userId},
      parser: (data) => (data as List)
          .map((item) => Post.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  // GET: একটা post
  Future<Post> getPost(int id) {
    return _api.get(
      ApiEndpoints.postById(id),
      parser: (data) => Post.fromJson(data as Map<String, dynamic>),
    );
  }

  // POST: নতুন post তৈরি
  Future<Post> createPost(Post post) {
    return _api.post(
      ApiEndpoints.posts,
      data: post.toJson(),
      parser: (data) => Post.fromJson(data as Map<String, dynamic>),
    );
  }

  // PUT: পুরো post বদলানো
  Future<Post> updatePost(Post post) {
    return _api.put(
      ApiEndpoints.postById(post.id),
      data: post.toJson(),
      parser: (data) => Post.fromJson(data as Map<String, dynamic>),
    );
  }

  // PATCH: শুধু title বদলানো
  Future<Post> updateTitle(int id, String title) {
    return _api.patch(
      ApiEndpoints.postById(id),
      data: {'title': title},
      parser: (data) => Post.fromJson(data as Map<String, dynamic>),
    );
  }

  // DELETE: post মুছে ফেলা
  Future<void> deletePost(int id) async {
    await _api.delete<void>(
      ApiEndpoints.postById(id),
      parser: (_) {},
    );
  }
}
