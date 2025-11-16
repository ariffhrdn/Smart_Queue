import 'package:flutter/material.dart';
// Import file login screen yang baru kita buat
import 'package:smart_queue/features/3_auth/login_screen.dart';

class KiosHomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kios Antrean Publik'),
        actions: [
          // Tombol untuk petugas login
          IconButton(
            icon: Icon(Icons.login),
            tooltip: 'Login Petugas',
            onPressed: () {
              // Navigasi ke Halaman Login
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Text('Ini adalah Halaman KIOS', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}