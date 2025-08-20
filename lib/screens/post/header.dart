import 'package:flutter/material.dart';

class PostHeader extends StatelessWidget {
  final String username;

  const PostHeader({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundImage: AssetImage('assets/avatar_placeholder.png'),
        radius: 20,
      ),
      title: Text(
        username,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
