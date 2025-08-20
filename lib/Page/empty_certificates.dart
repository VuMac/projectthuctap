// lib/widgets/empty_certificates.dart
import 'package:flutter/material.dart';

class EmptyCertificates extends StatelessWidget {
  final VoidCallback onRefresh;
  final VoidCallback? onPrimary; // nếu muốn mở “Danh sách chứng thư số”

  const EmptyCertificates({super.key, required this.onRefresh, this.onPrimary});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // LOGO công ty
            Image.asset(
              'assets/images/Logo-icon@4x.png',   // đổi sang file logo của bạn nếu cần
              height: 120,
            ),
            const SizedBox(height: 20),

            const Text(
              'Bạn chưa có chứng thư nào',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              'Tìm BMC eSign trong mục sản phẩm.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 16),

            // Nút chính (tùy chọn)
            if (onPrimary != null)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onPrimary,
                  icon: const Icon(Icons.security),
                  label: const Text('Xem danh sách chứng thư số'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                  ),
                ),
              ),

            if (onPrimary != null) const SizedBox(height: 8),
            TextButton(onPressed: onRefresh, child: const Text('Làm mới')),
          ],
        ),
      ),
    );
  }
}
