import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Mendapatkan stream status login (kita sudah pakai di splash_provider)
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Fungsi untuk Login
  Future<void> signInWithEmailPassword(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      // Tidak perlu return apa-apa, stream akan otomatis update
    } on FirebaseAuthException catch (e) {
      // Tangani error, misal 'user-not-found', 'wrong-password'
      // Kita 'throw' error-nya agar bisa ditangkap oleh provider
      throw Exception(e.message); 
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }

 // --- MODIFIKASI FUNGSI SIGN UP ---
  // Fungsi ini sekarang MENGEMBALIKAN User, bukan void
  Future<User?> signUpWithEmailPassword(
    String email, 
    String password,
  ) async {
    try {
      // 1. Buat user di Firebase Authentication
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // 2. Kembalikan user-nya. TITIK.
      //    Tugas AuthService selesai.
      return userCredential.user;
      
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }
  // --- BATAS MODIFIKASI ---

  // Fungsi untuk Logout (kita pakai di dasbor caller)
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Nanti Anda bisa tambahkan:
  // Future<void> signUp(...) async { ... }
}