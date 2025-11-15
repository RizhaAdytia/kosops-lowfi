import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tes/app/app_routes.dart';
import 'package:tes/shared/widgets/app_drawer.dart';

class UserHomePage extends StatelessWidget {
  const UserHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.grey[300],
        title: const Text('User Home'),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => context.push(AppRoutes.notification),
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      drawer: const AppDrawer(), // Drawer tetap ada untuk navigasi
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Placeholder for Announcement
          Container(
            height: 100,
            color: Colors.grey[300],
            margin: const EdgeInsets.only(bottom: 16),
            alignment: Alignment.center,
            child: const Text('Announcement Placeholder', style: TextStyle(color: Colors.black54)),
          ),

          // Placeholder for Quick Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildQuickAction(context, icon: Icons.qr_code_scanner, label: 'Scan Hadir', onTap: () => context.push(AppRoutes.scanActivity)),
              _buildQuickAction(context, icon: Icons.payment, label: 'Bayar Tagihan', onTap: () => context.push(AppRoutes.userBills)),
              _buildQuickAction(context, icon: Icons.report_problem_outlined, label: 'Lapor Masalah', onTap: () => context.push(AppRoutes.reportIssue)),
            ],
          ),
          const SizedBox(height: 24),

          // Placeholder for "Kamar Anda"
          Container(
            height: 150,
            color: Colors.grey[300],
            margin: const EdgeInsets.only(bottom: 16),
            alignment: Alignment.center,
            child: const Text('Your Room Placeholder', style: TextStyle(color: Colors.black54)),
          ),

          // Placeholder for "Tagihan Terakhir"
          Container(
            height: 100,
            color: Colors.grey[300],
            margin: const EdgeInsets.only(bottom: 16),
            alignment: Alignment.center,
            child: const Text('Latest Bill Placeholder', style: TextStyle(color: Colors.black54)),
          ),
          
          // Placeholder for a list of other rooms (for guests)
          const Text('Daftar Kamar (Guest View)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Container(
            height: 200,
            color: Colors.grey[200],
            alignment: Alignment.center,
            child: const Text('Rooms List Placeholder', style: TextStyle(color: Colors.black54)),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          const adminId = '_THE_ADMIN_UID_'; // ID Admin tetap sebagai placeholder
          context.go('${AppRoutes.chat}/$adminId', extra: {'username': 'Admin'});
        },
        label: const Text('Hubungi Admin'),
        icon: const Icon(Icons.chat_bubble_outline),
        backgroundColor: Colors.grey[400],
      ),
    );
  }

  Widget _buildQuickAction(BuildContext context, {required IconData icon, required String label, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(28),
            ),
            child: Icon(icon, color: onTap != null ? Colors.grey[800] : Colors.grey[500], size: 28),
          ),
          const SizedBox(height: 8),
          Text(label, style: Theme.of(context).textTheme.bodySmall, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}