import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tes/app/app_routes.dart';
import 'package:tes/shared/services/auth_service.dart';
import 'package:tes/shared/services/locator.dart';

/// Widget ini adalah menu geser (Drawer) kustom versi low-fidelity.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Header Placeholder
          Container(
            height: 200,
            color: Colors.grey[300],
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Picture Placeholder
                Container(
                  width: 70,
                  height: 70,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: const Icon(Icons.person, size: 40, color: Colors.grey),
                ),
                const SizedBox(height: 16),
                // User Info Placeholder
                Container(height: 16, width: 150, color: Colors.grey[400]),
                const SizedBox(height: 8),
                Container(height: 12, width: 100, color: Colors.grey[400]),
              ],
            ),
          ),

          // --- Menu Utama ---
          _buildDrawerItem(
            context,
            icon: Icons.edit_outlined,
            title: 'Edit Profil',
            route: AppRoutes.profile,
          ),
          _buildDrawerItem(
            context,
            icon: Icons.receipt_long_outlined,
            title: 'Riwayat Pembayaran',
            route: AppRoutes.paymentHistory,
          ),
          const Divider(),

          // --- Menu Bantuan & Informasi ---
          _buildDrawerItem(
            context,
            icon: Icons.help_outline,
            title: 'Pusat Bantuan',
            route: AppRoutes.help,
          ),
          _buildDrawerItem(
            context,
            icon: Icons.description_outlined,
            title: 'Syarat & Ketentuan',
            route: AppRoutes.terms,
          ),
          _buildDrawerItem(
            context,
            icon: Icons.settings_outlined,
            title: 'Pengaturan',
            route: AppRoutes.settings,
          ),
          const Divider(),

          // --- Tombol Logout ---
          ListTile(
            leading: Icon(Icons.logout, color: Colors.grey[800]),
            title: Text('Logout', style: TextStyle(color: Colors.grey[800])),
            onTap: () async {
              // Fungsi logout tetap dipertahankan
              await getIt<AuthService>().signOut();
              if (context.mounted) {
                context.go(AppRoutes.login);
              }
            },
          ),
        ],
      ),
    );
  }

  // Helper untuk membuat item drawer
  Widget _buildDrawerItem(BuildContext context, {required IconData icon, required String title, required String route}) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey[800]),
      title: Text(title, style: TextStyle(color: Colors.grey[800])),
      onTap: () {
        context.push(route);
        Navigator.of(context).pop(); // Tutup drawer
      },
    );
  }
}