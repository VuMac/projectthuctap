import 'package:flutter/material.dart';

/// ===== Model / Service =====
enum CertStatus { valid, expiring, expired }

class Certificate {
  final String id;
  final String name; // ví dụ: "VNPT-CA • Seri 123456"
  const Certificate({required this.id, required this.name});
}

abstract class CertificateService {
  Future<List<Certificate>> fetchCertificates({String? keyword, CertStatus? status});
}

/// Mock service (demo). Sau này đổi sang ApiCertificateService.
class MockCertificateService implements CertificateService {
  @override
  Future<List<Certificate>> fetchCertificates({String? keyword, CertStatus? status}) async {
    await Future.delayed(const Duration(milliseconds: 400));
    // ĐỂ EMPTY-STATE: trả rỗng
    // return const <Certificate>[];

    // ĐỂ CÓ DỮ LIỆU: trả vài item
    return const <Certificate>[

    ];
  }
}

/// ===== UI List Page (stub) =====
class CertificateListPage extends StatelessWidget {
  const CertificateListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final service = MockCertificateService(); // sau này thay API thật
    return Scaffold(
      appBar: AppBar(title: const Text('Chứng thư số')),
      body: FutureBuilder<List<Certificate>>(
        future: service.fetchCertificates(),
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final items = snap.data!;
          if (items.isEmpty) {
            return const Center(child: Text('Chưa có chứng thư'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) => ListTile(
              leading: const Icon(Icons.security),
              title: Text(items[i].name),
              subtitle: Text('ID: ${items[i].id}'),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              onTap: () {}, // TODO: xem chi tiết
            ),
          );
        },
      ),
    );
  }
}
