import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tes/app/app_routes.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.grey[300],
        title: const Text('Register Screen'),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.grey[800]),
          onPressed: () => context.pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Placeholder for Avatar/Icon
            Container(
              height: 120,
              width: 120,
              color: Colors.grey[300],
              alignment: Alignment.center,
              child: const Icon(Icons.person_add_alt_1, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 32),

            // Placeholder for Username Field
            Container(
              height: 50,
              color: Colors.grey[300],
              margin: const EdgeInsets.only(bottom: 16),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Text('Username Field', style: TextStyle(color: Colors.black54)),
            ),

            // Placeholder for Password Field
            Container(
              height: 50,
              color: Colors.grey[300],
              margin: const EdgeInsets.only(bottom: 16),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Text('Password Field', style: TextStyle(color: Colors.black54)),
            ),

            // Placeholder for Confirm Password Field
            Container(
              height: 50,
              color: Colors.grey[300],
              margin: const EdgeInsets.only(bottom: 24),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Text('Confirm Password Field', style: TextStyle(color: Colors.black54)),
            ),

            // Placeholder for Register Button
            GestureDetector(
              onTap: () => context.go(AppRoutes.login, extra: {'registered': true}),
              child: Container(
                height: 50,
                color: Colors.grey[400],
                alignment: Alignment.center,
                child: const Text('DAFTAR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 24),

            // Navigation to Login Screen
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Sudah punya akun?'),
                TextButton(
                  onPressed: () => context.pop(),
                  child: Text('Login di sini', style: TextStyle(color: Colors.grey[600])),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}