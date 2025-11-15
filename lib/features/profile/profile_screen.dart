import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tes/app/app_routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.grey[300],
        title: const Text('Profil'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        children: [
          _buildProfileHeader(context),
          const SizedBox(height: 24),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                _ProfileMenuTile(
                  icon: Icons.badge_outlined,
                  title: 'Ubah Nama Lengkap',
                  onTap: () => _showPlaceholderDialog(context, 'Ubah Nama'),
                ),
                const Divider(height: 1, indent: 16, endIndent: 16, color: Colors.white),
                _ProfileMenuTile(
                  icon: Icons.contact_page_outlined,
                  title: 'Ubah Info Kontak',
                  onTap: () => _showPlaceholderDialog(context, 'Ubah Kontak'),
                ),
                const Divider(height: 1, indent: 16, endIndent: 16, color: Colors.white),
                _ProfileMenuTile(
                  icon: Icons.image_outlined,
                  title: 'Ubah Foto Profil',
                  onTap: () => _showPlaceholderDialog(context, 'Ubah Foto'),
                ),
                const Divider(height: 1, indent: 16, endIndent: 16, color: Colors.white),
                _ProfileMenuTile(
                  icon: Icons.lock_outline,
                  title: 'Ubah Password',
                  onTap: () => _showPlaceholderDialog(context, 'Ubah Password'),
                ),
                const Divider(height: 1, indent: 16, endIndent: 16, color: Colors.white),
                _ProfileMenuTile(
                  icon: Icons.settings_outlined,
                  title: 'Pengaturan & Info',
                  onTap: () => context.go(AppRoutes.settings),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Column(
      children: [
        // Profile Picture Placeholder
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.grey[300],
          ),
          child: const Icon(Icons.person, size: 60, color: Colors.white),
        ),
        const SizedBox(height: 16),
        // User Info Placeholder
        Container(height: 24, width: 200, color: Colors.grey[300]),
        const SizedBox(height: 8),
        Container(height: 16, width: 150, color: Colors.grey[300]),
      ],
    );
  }

  // --- Placeholder Dialog ---
  Future<void> _showPlaceholderDialog(BuildContext context, String title) async {
    await showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text(title, style: const TextStyle(color: Colors.black87)),
        content: Container(
          height: 100,
          alignment: Alignment.center,
          child: Text('$title Placeholder', style: const TextStyle(color: Colors.black54)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Tutup', style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ProfileMenuTile({required this.icon, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey[800]),
      title: Text(title, style: TextStyle(fontSize: 16, color: Colors.grey[800])),
      trailing: Icon(Icons.chevron_right, color: Colors.grey[600]),
      onTap: onTap,
    );
  }
}