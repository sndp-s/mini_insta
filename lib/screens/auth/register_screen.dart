// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:mini_insta/services/registeration_service.dart';
// import 'package:mini_insta/exceptions/registeration.dart';

// class RegisterScreen extends StatefulWidget {
//   final VoidCallback onToggle;
//   const RegisterScreen({super.key, required this.onToggle});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _confirmPasswordController = TextEditingController();
//   final _usernameController = TextEditingController();
//   final _registrationService = RegistrationService();
//   File? _avatarFile;

//   String? errorMessage;
//   bool isLoading = false;

//   Future<void> _pickAvatar() async {
//     final picker = ImagePicker();
//     final picked = await picker.pickImage(source: ImageSource.gallery);
//     if (picked != null) {
//       setState(() => _avatarFile = File(picked.path));
//     }
//   }

//   Future<void> _register() async {
//     setState(() => errorMessage = null);

//     final email = _emailController.text.trim();
//     final password = _passwordController.text.trim();
//     final confirmPassword = _confirmPasswordController.text.trim();
//     final username = _usernameController.text.trim();

//     if ([email, password, confirmPassword, username].any((e) => e.isEmpty)) {
//       setState(() => errorMessage = "All fields are required.");
//       return;
//     }
//     if (password != confirmPassword) {
//       setState(() => errorMessage = "Passwords do not match.");
//       return;
//     }
//     if (_avatarFile == null) {
//       setState(() => errorMessage = "Please select a profile picture.");
//       return;
//     }

//     setState(() => isLoading = true);

//     try {
//       await _registrationService.register(
//         username: username,
//         email: email,
//         password: password,
//         avatarFile: _avatarFile!,
//       );

//       // Success: SnackBar + clear form
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text(
//             "Registration successful! Please check your email to verify your account.",
//           ),
//           backgroundColor: Colors.green,
//           duration: Duration(seconds: 4),
//         ),
//       );

//       _usernameController.clear();
//       _emailController.clear();
//       _passwordController.clear();
//       _confirmPasswordController.clear();
//       setState(() => _avatarFile = null);
//     } on RegistrationException catch (e) {
//       debugPrint(e.toString());
//       setState(() => errorMessage = e.toString());
//     } finally {
//       setState(() => isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 32),
//           child: Column(
//             children: [
//               const Text("Minstagram", style: TextStyle(fontSize: 40)),
//               const SizedBox(height: 32),
//               if (errorMessage != null)
//                 Text(
//                   errorMessage!,
//                   style: const TextStyle(color: Colors.red, fontSize: 14),
//                 ),
//               const SizedBox(height: 12),
//               GestureDetector(
//                 onTap: _pickAvatar,
//                 child: CircleAvatar(
//                   radius: 40,
//                   backgroundImage: _avatarFile != null
//                       ? FileImage(_avatarFile!)
//                       : null,
//                   child: _avatarFile == null
//                       ? const Icon(
//                           Icons.add_a_photo,
//                           size: 32,
//                           color: Colors.grey,
//                         )
//                       : null,
//                 ),
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                 controller: _usernameController,
//                 decoration: const InputDecoration(labelText: 'Username'),
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                 controller: _emailController,
//                 decoration: const InputDecoration(labelText: 'Email'),
//                 keyboardType: TextInputType.emailAddress,
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                 controller: _passwordController,
//                 decoration: const InputDecoration(labelText: 'Password'),
//                 obscureText: true,
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                 controller: _confirmPasswordController,
//                 decoration: const InputDecoration(
//                   labelText: 'Confirm Password',
//                 ),
//                 obscureText: true,
//               ),
//               const SizedBox(height: 20),
//               isLoading
//                   ? const CircularProgressIndicator()
//                   : ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blueAccent,
//                         minimumSize: const Size(double.infinity, 44),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       onPressed: _register,
//                       child: const Text(
//                         'Sign up',
//                         style: TextStyle(color: Colors.white),
//                       ),
//                     ),
//               const SizedBox(height: 20),
//               GestureDetector(
//                 onTap: widget.onToggle,
//                 child: const Text(
//                   "Already have an account? Log in",
//                   style: TextStyle(color: Colors.blueAccent),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mini_insta/services/registeration_service.dart';
import 'package:mini_insta/exceptions/registeration.dart';

class RegisterScreen extends StatefulWidget {
  final VoidCallback onToggle;
  const RegisterScreen({super.key, required this.onToggle});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  // final _usernameController = TextEditingController();
  // File? _avatarFile;
  final _registrationService = RegistrationService();

  String? errorMessage;
  bool isLoading = false;

  // Future<void> _pickAvatar() async {
  //   final picker = ImagePicker();
  //   final picked = await picker.pickImage(source: ImageSource.gallery);
  //   if (picked != null) {
  //     setState(() => _avatarFile = File(picked.path));
  //   }
  // }

  Future<void> _register() async {
    setState(() => errorMessage = null);

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();
    // final username = _usernameController.text.trim();

    // if ([email, password, confirmPassword, username].any((e) => e.isEmpty)) {
    if ([email, password, confirmPassword].any((e) => e.isEmpty)) {
      setState(() => errorMessage = "All fields are required.");
      return;
    }
    if (password != confirmPassword) {
      setState(() => errorMessage = "Passwords do not match.");
      return;
    }
    // if (_avatarFile == null) {
    //   setState(() => errorMessage = "Please select a profile picture.");
    //   return;
    // }

    setState(() => isLoading = true);

    try {
      await _registrationService.register(
        // username: username,
        email: email,
        password: password,
        // avatarFile: _avatarFile!,
      );

      // Success: SnackBar + clear form
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Registration successful! Please check your email to verify your account.",
          ),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 4),
        ),
      );

      _emailController.clear();
      _passwordController.clear();
      _confirmPasswordController.clear();
      // _usernameController.clear();
      // setState(() => _avatarFile = null);

      // TODO: redirect to login screen or feed...
    } on RegistrationException catch (e) {
      debugPrint(e.toString());
      setState(() => errorMessage = e.toString());
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              const Text("Minstagram", style: TextStyle(fontSize: 40)),
              const SizedBox(height: 32),
              if (errorMessage != null)
                Text(
                  errorMessage!,
                  style: const TextStyle(color: Colors.red, fontSize: 14),
                ),
              const SizedBox(height: 12),
              // GestureDetector(
              //   onTap: _pickAvatar,
              //   child: CircleAvatar(
              //     radius: 40,
              //     backgroundImage: _avatarFile != null
              //         ? FileImage(_avatarFile!)
              //         : null,
              //     child: _avatarFile == null
              //         ? const Icon(
              //             Icons.add_a_photo,
              //             size: 32,
              //             color: Colors.grey,
              //           )
              //         : null,
              //   ),
              // ),
              // const SizedBox(height: 12),
              // TextField(
              //   controller: _usernameController,
              //   decoration: const InputDecoration(labelText: 'Username'),
              // ),
              // const SizedBox(height: 12),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _confirmPasswordController,
                decoration: const InputDecoration(
                  labelText: 'Confirm Password',
                ),
                obscureText: true,
              ),
              const SizedBox(height: 20),
              isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        minimumSize: const Size(double.infinity, 44),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: _register,
                      child: const Text(
                        'Sign up',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: widget.onToggle,
                child: const Text(
                  "Already have an account? Log in",
                  style: TextStyle(color: Colors.blueAccent),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
