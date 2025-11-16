import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_queue/providers/auth_provider.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _namaController = TextEditingController();
  // Untuk sederhana, kita hardcode serviceId. Nanti ini bisa jadi Dropdown.
  final String _serviceId = "CS"; 

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _namaController.dispose();
    super.dispose();
  }

  void _submitRegister() {
    // Panggil fungsi signUp dari provider
    ref.read(authControllerProvider.notifier).signUp(
          _emailController.text.trim(),
          _passwordController.text.trim(),
          _namaController.text.trim(),
          _serviceId, // Nanti ini bisa diganti
        );
  }

  @override
  Widget build(BuildContext context) {
    // "watch" state dari controller
    final authState = ref.watch(authControllerProvider);

    // "listen" untuk menampilkan error
    ref.listen<AsyncValue<void>>(
      authControllerProvider,
      (previous, next) {
        if (next.hasError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(next.error.toString()),
              backgroundColor: Colors.red,
            ),
          );
        }
        // Jika sukses, SplashScreen akan otomatis navigasi.
        // Kita juga bisa pop() halaman ini
        if (!next.isLoading && !next.hasError && previous != next) {
          // Jika sukses, kembali ke halaman sebelumnya (Login)
          // atau biarkan SplashScreen menangani (jika auto-login)
           Navigator.of(context).pop(); 
        }
      },
    );

    return Scaffold(
      appBar: AppBar(title: Text('Daftar Petugas Baru')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _namaController,
              decoration: InputDecoration(labelText: 'Nama Lengkap'),
            ),
            SizedBox(height: 8),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 8),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            // Nanti di sini bisa tambahkan Dropdown untuk pilih Service ("CS" / "TELLER")
            SizedBox(height: 24),
            
            authState.isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _submitRegister,
                    child: Text('Daftar'),
                  ),
          ],
        ),
      ),
    );
  }
}