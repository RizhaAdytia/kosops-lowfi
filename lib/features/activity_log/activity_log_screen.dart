import 'package:flutter/material.dart';

class ActivityLogScreen extends StatelessWidget {
  const ActivityLogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Di Admin Panel, screen ini tidak butuh AppBar sendiri
    final bool isStandalone = ModalRoute.of(context)?.isFirst ?? false;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: isStandalone
          ? AppBar(
              backgroundColor: Colors.grey[300],
              title: const Text('Log Aktivitas'),
              elevation: 0,
            )
          : null,
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: 15, // Menampilkan 15 item placeholder
        itemBuilder: (context, index) {
          final isEven = index % 2 == 0;
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            height: 70,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  // Placeholder for Icon
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isEven ? Colors.grey[300] : Colors.grey[400],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Placeholder for Text
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(height: 14, width: 200, color: Colors.grey[350]),
                        const SizedBox(height: 8),
                        Container(height: 12, width: 120, color: Colors.grey[300]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}