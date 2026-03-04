import 'package:flutter/material.dart';

import 'host/auth/login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تطبيق الحجز'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildRoleButton(
              context,
              label: 'تطبيق العميل',
              color: Colors.teal,
              onTap: () {
                // TODO: انتقل إلى شاشة تسجيل دخول العميل
              },
            ),
            const SizedBox(height: 20),
            _buildRoleButton(
              context,
              label: 'تطبيق المضيف',
              color: Colors.deepOrange,
              onTap: () {
                // TODO: انتقل إلى شاشة تسجيل دخول المضيف
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HostLoginScreen()),
                );
              },
            ),
            const SizedBox(height: 20),
            _buildRoleButton(
              context,
              label: 'تطبيق المشرف',
              color: Colors.indigo,
              onTap: () {
                // TODO: انتقل إلى شاشة تسجيل دخول المشرف
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleButton(
    BuildContext context, {
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
