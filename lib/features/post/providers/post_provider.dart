import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/network_provider.dart';
import '../models/post.dart';
import '../services/post_service.dart';

final postServiceProvider = Provider<PostService>((ref) {
  return PostService(ref.watch(apiClientProvider));
});

class PostsNotifier extends AsyncNotifier<List<Post>> {
  PostService get _service => ref.read(postServiceProvider);

  // READ: শুরুর লোড (loading/error/data নিজেই সামলায়)
  @override
  Future<List<Post>> build() async {
    return ref.watch(postServiceProvider).getPosts();
  }

  // CREATE
  Future<void> addPost({required String title, required String body}) async {
    final created = await _service.createPost(
      Post(id: 0, userId: 1, title: title, body: body),
    );

    final current = state.value ?? [];

    // JSONPlaceholder সবসময় id 101 ফেরত দেয়, তাই লোকালি unique id বানাই
    final maxId = current.isEmpty
        ? 0
        : current.map((p) => p.id).reduce((a, b) => a > b ? a : b);

    state = AsyncData([created.copyWith(id: maxId + 1), ...current]);
  }

  // UPDATE (PATCH: শুধু title)
  Future<void> updateTitle(int id, String newTitle) async {
    await _service.updateTitle(id, newTitle);

    final current = state.value ?? [];
    state = AsyncData([
      for (final post in current)
        if (post.id == id) post.copyWith(title: newTitle) else post,
    ]);
  }

  // DELETE (optimistic: আগে লিস্ট থেকে সরাই, ব্যর্থ হলে ফিরিয়ে আনি)
  Future<void> deletePost(int id) async {
    final current = state.value ?? [];
    final index = current.indexWhere((p) => p.id == id);
    if (index == -1) return;

    final removed = current[index];
    state = AsyncData([...current]..removeAt(index));

    try {
      await _service.deletePost(id);
    } catch (e) {
      final now = state.value ?? [];
      state = AsyncData([...now]..insert(index.clamp(0, now.length), removed));
      rethrow; // UI-তে error দেখানোর জন্য
    }
  }
}

final postsProvider = AsyncNotifierProvider<PostsNotifier, List<Post>>(
  PostsNotifier.new,
);
