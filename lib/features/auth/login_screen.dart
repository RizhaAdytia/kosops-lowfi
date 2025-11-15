import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tes/app/app_routes.dart';
import 'package:tes/shared/services/auth_service.dart';
import 'package:tes/shared/services/locator.dart';

class LoginScreen extends StatefulWidget {
  final bool isRegistered;

  const LoginScreen({super.key, this.isRegistered = false});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.isRegistered) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Registrasi berhasil! Silakan login.')),
        );
      });
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    setState(() => _loading = true);
    try {
      // Menggunakan service autentikasi yang sudah ada
      await getIt<AuthService>().signIn(
        username: _usernameController.text,
        password: _passwordController.text,
      );
      if (mounted) context.go(AppRoutes.home);
    } catch (e) {
      // Menampilkan error jika login gagal
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString()), backgroundColor: Colors.red.shade300),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.grey[300],
        title: const Text(''), // Judul dihilangkan
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Placeholder for Logo
            Container(
              height: 150,
              width: 150,
              color: Colors.grey[300],
              alignment: Alignment.center,
              child: Icon(Icons.image_outlined, size: 50, color: Colors.grey[400]),
            ),
            const SizedBox(height: 48),

            // Username Field
            TextFormField(
              controller: _usernameController,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[200],
                border: InputBorder.none,
                hintText: 'admin', // Hint untuk kemudahan testing
                hintStyle: TextStyle(color: Colors.grey[400]),
              ),
            ),
            const SizedBox(height: 16),

            // Password Field
            TextFormField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[200],
                border: InputBorder.none,
                hintText: 'admin123', // Hint untuk kemudahan testing
                hintStyle: TextStyle(color: Colors.grey[400]),
              ),
            ),
            const SizedBox(height: 24),

            // Login Button
            GestureDetector(
              onTap: _loading ? null : _handleLogin,
              child: Container(
                height: 50,
                color: Colors.grey[400],
                alignment: Alignment.center,
                child: _loading
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : Container(), // Tidak ada teks 'LOGIN'
              ),
            ),
            const SizedBox(height: 24),

            // Navigation to Register Screen
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(height: 14, width: 120, color: Colors.grey[200]),
                const SizedBox(width: 8),
                Container(height: 14, width: 80, color: Colors.grey[300]),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
