// ---
// client side lib based registration
// broken: breaks on upload and things I guess...
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mini_insta/services/auth_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:mini_insta/exceptions/registeration.dart';

class RegistrationService {
  final _authService = AuthService();

  // todo: type annotate them
  Future<void> register({
    required String email,
    required String password,
    // required String username,
    // required File avatarFile,
  }) async {
    try {
      // Sign up
      final user = await _authService.signUp(email: email, password: password);

      // // Upload avatar
      // final filePath = "${user.id}/avatar.jpg";
      // await Supabase.instance.client.storage
      //     .from('avatars')
      //     .upload(
      //       filePath,
      //       avatarFile,
      //       fileOptions: const FileOptions(upsert: true),
      //     );

      // // Get public URL (v2 returns String directly)
      // final publicUrl = Supabase.instance.client.storage
      //     .from('avatars')
      //     .getPublicUrl(filePath);

      // // Insert into profiles
      // await Supabase.instance.client.from('profiles').insert({
      //   'id': user.id,
      //   'username': username,
      //   'avatar_url': publicUrl,
      // });
    // } on StorageException catch (e) {
    //   if (e.statusCode == '403') {
    //     throw RegistrationException(
    //       "$username is taken, please choose a different username",
    //     );
    //   }
    //   rethrow;
    } on AuthException catch (e) {
      throw RegistrationException(e.message);
    } catch (e) {
      debugPrint(e.toString());
      throw RegistrationException('Something went wrong. Please try again.');
    }
  }
}

// ---
// serverless function based registration
// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:mini_insta/exceptions/registeration.dart';

// const SUPABASE_ANON_KEY =
//     "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVuZ2ZnYmVrcGlkZHN3end3eXpkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTUwNTc2MzMsImV4cCI6MjA3MDYzMzYzM30.bmSyETyQalrIOAfmgC3Drg0B7IPFJNh2gtGdw6_E2JE";

// class RegistrationService {
//   final String edgeFunctionUrl =
//       "https://ungfgbekpiddswzwwyzd.supabase.co/functions/v1/register";

//   Future<void> register({
//     required String username,
//     required String email,
//     required String password,
//     required File avatarFile,
//   }) async {
//     try {
//       debugPrint("[RegistrationService] Starting registration for: $email");

//       debugPrint("[RegistrationService] Reading avatar file");
//       final avatarBytes = await avatarFile.readAsBytes();
//       final avatarBase64 = base64Encode(avatarBytes);
//       debugPrint(
//         "[RegistrationService] Avatar file read and encoded (size: ${avatarBytes.length} bytes)",
//       );

//       debugPrint(
//         "[RegistrationService] Sending request to Edge Function: $edgeFunctionUrl",
//       );
//       final response = await http.post(
//         Uri.parse(edgeFunctionUrl),
//         headers: {
//           "Content-Type": "application/json",
//           "Authorization": "Bearer $SUPABASE_ANON_KEY",
//         },
//         body: jsonEncode({
//           "username": username,
//           "email": email,
//           "password": password,
//           "avatarBase64": avatarBase64,
//         }),
//       );
//       debugPrint(
//         "[RegistrationService] Response status: ${response.statusCode}",
//       );

//       final json = jsonDecode(response.body);
//       debugPrint("[RegistrationService] Response body: $json");

//       if (response.statusCode != 200) {
//         final errorMsg = json["error"] ?? "Registration failed";
//         debugPrint("[RegistrationService] Registration error: $errorMsg");
//         throw RegistrationException(errorMsg);
//       }

//       debugPrint("[RegistrationService] Registration successful for: $email");
//     } catch (e) {
//       debugPrint("[RegistrationService] Exception occurred: $e");
//       throw RegistrationException(e.toString());
//     }
//   }
// }
