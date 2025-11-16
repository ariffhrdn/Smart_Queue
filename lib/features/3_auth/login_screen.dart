import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_queue/providers/auth_provider.dart';
import 'package:smart_queue/features/3_auth/register_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitLogin() {
    // Panggil fungsi login dari provider
    ref.read(authControllerProvider.notifier).login(
          _emailController.text.trim(),
          _passwordController.text.trim(),
        );
  }

  @override
  Widget build(BuildContext context) {
    // "watch" state dari controller kita
    final authState = ref.watch(authControllerProvider);

    // "listen" untuk menampilkan error ATAU navigasi
    ref.listen<AsyncValue<void>>(
      authControllerProvider,
      (previousState, nextState) { 
        
        // Bagian 1: Menampilkan error jika ada
        if (nextState.hasError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(nextState.error.toString()),
              backgroundColor: Colors.red,
            ),
          );
        }

        // Bagian 2: Navigasi jika SUKSES
        // Ini adalah logika kuncinya:
        
        // Apakah kita sebelumnya dalam status 'loading'?
        final bool wasLoading = previousState?.isLoading ?? false;
        
        // Apakah kita sekarang SUDAH TIDAK loading DAN TIDAK error?
        if (wasLoading && !nextState.isLoading && !nextState.hasError) {
          
          // ---- INILAH SOLUSINYA ----
          // Login berhasil!
          // Tutup semua layar (LoginScreen & KioskScreen)
          // sampai kembali ke layar PERTAMA (yaitu SplashScreen)
          Navigator.of(context).popUntil((route) => route.isFirst);
          // --------------------------
        }
      },
    );

    return Scaffold(
      appBar: AppBar(title: Text('Login Petugas')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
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
            SizedBox(height: 24),
            
            // Tampilkan tombol atau loading
            authState.isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _submitLogin,
                    child: Text('Login'),
                  ),

            SizedBox(height: 16),
            TextButton(
              onPressed: () {
                // Navigasi ke Halaman Register
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RegisterScreen()),
                );
              },
              child: Text('Belum punya akun? Daftar di sini'),
            )
          ],
        ),
      ),
    );
  }
}