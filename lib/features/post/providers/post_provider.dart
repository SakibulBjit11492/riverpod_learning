import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/network_provider.dart';
import '../models/post.dart';
import '../services/post_service.dart';

final postServiceProvider = Provider<PostService>((ref) {
  return PostService(ref.watch(apiClientProvider));
});

final postsProvider = FutureProvider<List<Post>>((ref) async {
  return ref.watch(postServiceProvider).getPosts();
});
