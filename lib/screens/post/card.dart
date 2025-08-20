import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'header.dart';
import 'image.dart';
import 'actions.dart';
import 'caption.dart';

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

  // Shimmer constructor for placeholder loading
  const PostCard.shimmer({super.key})
      : post = const {},
        liked = false,
        likeCount = 0,
        onLikeToggle = _noop;

  static void _noop() {} // Placeholder callback (unused)

  @override
  Widget build(BuildContext context) {
    if (post.isEmpty) {
      // Shimmer placeholder for loading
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

    final displayUser = post['user_email'] ?? 'email_placeholder'; 
    // final displayUser = post['username'] ?? 'username_placeholder'; // optional

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PostHeader(username: displayUser),
        PostImage(imageUrl: post['image_url']),
        PostActions(
          liked: liked,
          likeCount: likeCount,
          onLikeToggle: onLikeToggle,
          timestamp: relativeTime,
        ),
        if ((post['caption'] ?? '').toString().isNotEmpty)
          PostCaption(
            username: displayUser,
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
