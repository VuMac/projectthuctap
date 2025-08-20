// lib/Page/other_page.dart

import 'package:flutter/material.dart';

class OtherPage extends StatelessWidget {
  const OtherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 3,
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
          children: [
            _buildUtilityItem(
              context,
              icon: Icons.assignment,
              label: 'Danh sách chứng thư số',
              onTap: () {
                // TODO: Logic chuyển trang
              },
            ),
            _buildUtilityItem(
              context,
              icon: Icons.edit_note,
              label: 'Danh sách xác thực ký',
              onTap: () {
                // TODO: Logic chuyển trang
              },
            ),
            _buildUtilityItem(
              context,
              icon: Icons.delete,
              label: 'Hủy đăng ký thiết bị',
              onTap: () {
                // TODO: Logic chuyển trang
              },
            ),
            _buildUtilityItem(
              context,
              icon: Icons.manage_accounts,
              label: 'Quản lý thiết bị',
              onTap: () {
                // TODO: Logic chuyển trang
              },
            ),
            _buildUtilityItem(
              context,
              icon: Icons.receipt_long,
              label: 'Nghiệm thu CTS',
              onTap: () {
                // TODO: Logic chuyển trang
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUtilityItem(BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.blue),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}