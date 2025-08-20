import 'package:flutter/material.dart';

class PostActions extends StatelessWidget {
  final bool liked;
  final int likeCount;
  final VoidCallback onLikeToggle;
  final String timestamp;

  const PostActions({
    super.key,
    required this.liked,
    required this.likeCount,
    required this.onLikeToggle,
    required this.timestamp,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              liked ? Icons.favorite : Icons.favorite_border,
              color: liked ? Colors.red : null,
            ),
            onPressed: onLikeToggle,
          ),
          Text('$likeCount'),
          const Spacer(),
          Text(
            timestamp,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
