import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CallerDashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dasbor Petugas (Caller)'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              // Tambahkan fungsi logout
              FirebaseAuth.instance.signOut();
            },
          )
        ],
      ),
      body: Center(
        child: Text('Ini adalah Halaman CALLER', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}