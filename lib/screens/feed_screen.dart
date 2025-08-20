import 'package:flutter/material.dart';
import 'package:mini_insta/services/post_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:mini_insta/screens/post/card.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  late Future<List<Map<String, dynamic>>> _postsFuture;
  final String _userId = Supabase.instance.client.auth.currentUser!.id;
  final PostService _postService = PostService();

  @override
  void initState() {
    super.initState();
    _refreshPosts();
  }

  void _refreshPosts() {
    _postsFuture = _postService.fetchPosts();
    debugPrint("posts fetched");
  }

  Future<void> _toggleLike(String postId) async {
    await _postService.toggleLikePost(postId: postId, userId: _userId);
    setState(_refreshPosts); // triggers full feed reload on like/unlike (not live)
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Feed'), centerTitle: true),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _postsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // Shimmer placeholders while loading
            return ListView.builder(
              itemCount: 5,
              itemBuilder: (context, _) => const PostCard.shimmer(),
            );
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final posts = snapshot.data ?? [];
          if (posts.isEmpty) {
            return const Center(child: Text('No posts yet.'));
          }

          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];
              return PostCard(
                post: post,
                liked: post['liked_by_me'] ?? false,
                likeCount: post['like_count'] ?? 0,
                onLikeToggle: () => _toggleLike(post['id']),
              );
            },
          );
        },
      ),
    );
  }
}
