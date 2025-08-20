import 'package:flutter/material.dart';

class PostHeader extends StatelessWidget {
  final String username;

  const PostHeader({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundImage: NetworkImage('https://via.placeholder.com/150'),
        radius: 20,
      ),
      title: Text(
        username,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
