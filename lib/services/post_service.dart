// // ---
// // userid based flow
// import 'dart:io';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:path/path.dart' as path;

// class PostService {
//   final SupabaseClient _client = Supabase.instance.client;
//   final String _bucket = 'post-images';

//   Future<void> createPost({
//     required File imageFile,
//     required String caption,
//     required String userId,
//   }) async {
//     final ext = path.extension(imageFile.path);
//     final fileName = '${DateTime.now().millisecondsSinceEpoch}$ext';
//     final filePath = '$userId/$fileName';

//     await _client.storage.from(_bucket).upload(filePath, imageFile);

//     final publicUrl = _client.storage.from(_bucket).getPublicUrl(filePath);

//     await _client.from('posts').insert({
//       'user_id': userId,
//       'image_url': publicUrl,
//       'caption': caption,
//       'created_at': DateTime.now().toIso8601String(),
//     });
//   }

//   Future<List<Map<String, dynamic>>> fetchPosts() async {
//     final userId = _client.auth.currentUser?.id;

//     final res = await _client
//         .from('posts')
//         .select('''
//           id,
//           user_id,
//           image_url,
//           caption,
//           created_at,
//           likes!left(user_id)
//         ''')
//         .order('created_at', ascending: false);

//     final posts = List<Map<String, dynamic>>.from(res);

//     // Transform: add like_count + liked_by_me
//     for (var post in posts) {
//       final likesList = (post['likes'] ?? []) as List;
//       post['like_count'] = likesList.length;
//       post['liked_by_me'] = likesList.any((like) => like['user_id'] == userId);
//     }

//     return posts;
//   }

//   Future<void> toggleLikePost({
//     required String postId,
//     required String userId,
//   }) async {
//     final existing = await _client.from('likes').select().match({
//       'post_id': postId,
//       'user_id': userId,
//     });

//     if (existing.isNotEmpty) {
//       await _client.from('likes').delete().match({
//         'post_id': postId,
//         'user_id': userId,
//       });
//     } else {
//       await _client.from('likes').insert({
//         'post_id': postId,
//         'user_id': userId,
//       });
//     }
//   }
// }

// ---
// email based flow
// ---
// userid based flow
import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path/path.dart' as path;

class PostService {
  final SupabaseClient _client = Supabase.instance.client;
  final String _bucket = 'post-images';

  Future<void> createPost({
    required File imageFile,
    required String caption,
    required String userId,
  }) async {
    final ext = path.extension(imageFile.path);
    final fileName = '${DateTime.now().millisecondsSinceEpoch}$ext';
    final filePath = '$userId/$fileName';

    await _client.storage.from(_bucket).upload(filePath, imageFile);

    final publicUrl = _client.storage.from(_bucket).getPublicUrl(filePath);

    await _client.from('posts').insert({
      'user_id': userId,
      'image_url': publicUrl,
      'caption': caption,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, dynamic>>> fetchPosts() async {
    final userId = _client.auth.currentUser?.id;

    // Query the view instead of the posts table
    final res = await _client
        .from('posts_with_users')
        .select('''
        id,
        user_id,
        image_url,
        caption,
        created_at,
        likes!left(user_id),
        user_email
      ''')
        .order('created_at', ascending: false);

    final posts = List<Map<String, dynamic>>.from(res);

    // Transform: add like_count + liked_by_me
    for (var post in posts) {
      final likesList = (post['likes'] ?? []) as List;
      post['like_count'] = likesList.length;
      post['liked_by_me'] = likesList.any((like) => like['user_id'] == userId);
    }

    return posts;
  }

  Future<void> toggleLikePost({
    required String postId,
    required String userId,
  }) async {
    final existing = await _client.from('likes').select().match({
      'post_id': postId,
      'user_id': userId,
    });

    if (existing.isNotEmpty) {
      await _client.from('likes').delete().match({
        'post_id': postId,
        'user_id': userId,
      });
    } else {
      await _client.from('likes').insert({
        'post_id': postId,
        'user_id': userId,
      });
    }
  }
}
