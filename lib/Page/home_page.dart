// lib/Page/home_page.dart

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import firebase_auth
import 'package:projectthuctap/Page/other_page.dart';
import 'package:projectthuctap/Page/login_page.dart';
import 'package:projectthuctap/Page/document_list_page.dart';
import 'package:projectthuctap/Page/certificate_list_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    // Lấy thông tin người dùng hiện tại từ Firebase
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('BMC eSign'),
        backgroundColor: Colors.red,
      ),
      body: const OtherPage(),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              // Hiển thị tên người dùng, nếu có. Nếu không, hiển thị 'Người dùng'
              accountName: Text(user?.displayName ?? 'Người dùng'),
              // Hiển thị email của người dùng
              accountEmail: Text(user?.email ?? 'Không có email'),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Colors.blue),
              ),
              decoration: const BoxDecoration(
                color: Colors.red,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.description),
              title: const Text('Quản lý tài liệu'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DocumentListPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.security),
              title: const Text('Quản lý chứng thư'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CertificateListPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Thông tin ứng dụng'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Chuyển đến màn hình thông tin ứng dụng
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Đăng xuất'),
              onTap: () async {
                // Thực hiện đăng xuất từ Firebase
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                      (Route<dynamic> route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}