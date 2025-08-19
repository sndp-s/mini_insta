import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'post_header.dart';
import 'post_image.dart';
import 'post_actions.dart';
import 'post_caption.dart';

class PostCard extends StatelessWidget {
  final Map<String, dynamic> post;
  final bool liked;
  final int likeCount;
  final VoidCallback onLikeToggle;

  const PostCard({
    super.key,
    required this.post,
    required this.liked,
    required this.likeCount,
    required this.onLikeToggle,
  });

  const PostCard.shimmer({super.key})
    : post = const {},
      liked = false,
      likeCount = 0,
      onLikeToggle = _noop;

  static void _noop() {}

  @override
  Widget build(BuildContext context) {
    if (post.isEmpty) {
      // Shimmer placeholder
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.grey.shade300,
              radius: 20,
            ),
            title: Container(
              width: 100,
              height: 12,
              color: Colors.grey.shade300,
            ),
          ),
          _buildShimmerImage(300),
        ],
      );
    }

    final createdAt = DateTime.tryParse(post['created_at'] ?? '');
    final relativeTime = createdAt != null
        ? timeago.format(createdAt, locale: 'en_short')
        : '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PostHeader(username: post['username'] ?? 'username_placeholder'),
        PostImage(imageUrl: post['image_url']),
        PostActions(
          liked: liked,
          likeCount: likeCount,
          onLikeToggle: onLikeToggle,
          timestamp: relativeTime,
        ),
        if ((post['caption'] ?? '').toString().isNotEmpty)
          PostCaption(
            username: post['username'] ?? 'username_placeholder',
            caption: post['caption'],
          ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildShimmerImage(double height) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: double.infinity,
        height: height,
        color: Colors.white,
      ),
    );
  }
}
