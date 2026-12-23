import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/post.dart';
import '../providers/post_provider.dart';
import 'widgets/post_form_dialog.dart';

typedef PostFormResult = ({String title, String body});

class PostPage extends ConsumerWidget {
  const PostPage({super.key});

  // action চালাও, সফল বা ব্যর্থ হলে SnackBar দেখাও
  Future<void> _run(
    ScaffoldMessengerState messenger,
    Future<void> Function() action,
    String successMessage,
  ) async {
    try {
      await action();
      messenger.showSnackBar(SnackBar(content: Text(successMessage)));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  // CREATE
  Future<void> _addPost(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await showDialog<PostFormResult>(
      context: context,
      builder: (_) => const PostFormDialog(dialogTitle: 'New post'),
    );
    if (result == null) return;

    await _run(
      messenger,
      () => ref
          .read(postsProvider.notifier)
          .addPost(title: result.title, body: result.body),
      'Post created',
    );
  }

  // UPDATE
  Future<void> _editTitle(BuildContext context, WidgetRef ref, Post post) async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await showDialog<PostFormResult>(
      context: context,
      builder: (_) => PostFormDialog(
        dialogTitle: 'Edit title',
        initialTitle: post.title,
        showBody: false,
      ),
    );
    if (result == null) return;

    await _run(
      messenger,
      () => ref.read(postsProvider.notifier).updateTitle(post.id, result.title),
      'Title updated',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final postsAsync = ref.watch(postsProvider);
    final count = postsAsync.value?.length ?? 0;

    return Scaffold(
      appBar: AppBar(title: Text('Posts ($count)')),
      body: postsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Error: $error'),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => ref.invalidate(postsProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (posts) => RefreshIndicator(
          onRefresh: () => ref.refresh(postsProvider.future),
          child: ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];

              // DELETE: বাঁ দিকে swipe
              return Dismissible(
                key: ValueKey(post.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (_) {
                  _run(
                    ScaffoldMessenger.of(context),
                    () => ref.read(postsProvider.notifier).deletePost(post.id),
                    'Post deleted',
                  );
                },
                child: ListTile(
                  leading: CircleAvatar(child: Text('${post.id}')),
                  title: Text(post.title),
                  subtitle: Text(
                    post.body,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(Icons.edit, size: 18),
                  onTap: () => _editTitle(context, ref, post), // UPDATE
                ),
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addPost(context, ref), // CREATE
        child: const Icon(Icons.add),
      ),
    );
  }
}
