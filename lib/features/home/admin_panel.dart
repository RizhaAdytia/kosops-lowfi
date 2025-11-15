import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tes/app/app_routes.dart';
import 'package:tes/shared/widgets/app_drawer.dart';

class AdminPanel extends StatefulWidget {
  const AdminPanel({super.key});

  @override
  State<AdminPanel> createState() => _AdminPanelState();
}

class _AdminPanelState extends State<AdminPanel> {
  int _activeTabIndex = 0;

  // Placeholder widgets for each tab
  final List<Widget> _tabPages = [
    _buildPlaceholderPage('Laporan'),
    _buildPlaceholderPage('Kamar'),
    _buildPlaceholderPage('Tagihan'),
    _buildPlaceholderPage('Pengajuan'),
    _buildPlaceholderPage('Pengaduan'),
    _buildPlaceholderPage('Pesan'),
    _buildPlaceholderPage('Pengumuman'),
    _buildPlaceholderPage('Log Aktivitas'),
  ];

  static Widget _buildPlaceholderPage(String title) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.grey[200],
        child: Text(
          '$title Page Placeholder',
          style: const TextStyle(fontSize: 24, color: Colors.black54),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.grey[300],
        title: const Text('Admin Panel'),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => context.push(AppRoutes.notification),
            icon: const Icon(Icons.notifications_outlined),
          ),
          // Placeholder for Theme Toggle
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.dark_mode_outlined),
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: IndexedStack(
        index: _activeTabIndex,
        children: _tabPages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _activeTabIndex,
        onDestinationSelected: (index) => setState(() => _activeTabIndex = index),
        backgroundColor: Colors.grey[200],
        indicatorColor: Colors.grey[400],
        destinations: const [
          NavigationDestination(icon: Icon(Icons.bar_chart_outlined), label: 'Laporan'),
          NavigationDestination(icon: Icon(Icons.bed_outlined), label: 'Kamar'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Tagihan'),
          NavigationDestination(icon: Icon(Icons.inbox_outlined), label: 'Pengajuan'),
          NavigationDestination(icon: Icon(Icons.report_problem_outlined), label: 'Pengaduan'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Pesan'),
          NavigationDestination(icon: Icon(Icons.campaign_outlined), label: 'Pengumuman'),
          NavigationDestination(icon: Icon(Icons.history_toggle_off_outlined), label: 'Log'),
        ],
      ),
      floatingActionButton: _getFabForTab(context, _activeTabIndex),
    );
  }

  Widget? _getFabForTab(BuildContext context, int index) {
    // FABs for specific tabs
    if (index == 2 || index == 6) {
      return FloatingActionButton(
        onPressed: () {
          // Placeholder action
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Placeholder FAB Action')),
          );
        },
        backgroundColor: Colors.grey[400],
        child: const Icon(Icons.add),
      );
    }
    return null;
  }
}