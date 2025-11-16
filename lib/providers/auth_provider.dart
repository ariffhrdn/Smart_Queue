import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_queue/services/auth_services.dart';
import 'package:smart_queue/services/rtdb_service.dart';
import 'package:smart_queue/models/petugas_model.dart';

// 1. Provider untuk Service
//    Ini agar AuthService bisa di-inject ke provider lain
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

// Menambahkan RtdbService ke provider ini
final rtdbServiceProvider = Provider<RtdbService>((ref) {
  return RtdbService();
});

// 2. Provider Stream
//    Untuk 'SplashScreen' mendengarkan status login
final authStateProvider = StreamProvider.autoDispose<User?>((ref) {
  // Ambil service dari provider di atas
  final authService = ref.watch(authServiceProvider);
  return authService.authStateChanges;
});


// 3. Provider Controller 
//    Untuk 'LoginScreen' memanggil fungsi login
//    Kita pakai AsyncValue untuk menangani state loading & error
final authControllerProvider = 
    StateNotifierProvider.autoDispose<AuthController, AsyncValue<void>>((ref) {
  
  final authService = ref.read(authServiceProvider);
  // Tambahkan RtdbService ke controller
  final rtdbService = ref.read(rtdbServiceProvider); 
  return AuthController(authService, rtdbService); // Kirim ke constructor
});

class AuthController extends StateNotifier<AsyncValue<void>> {
  final AuthService _authService;
  final RtdbService _rtdbService;

  AuthController(this._authService, this._rtdbService) : super(const AsyncValue.data(null));

  Future<void> login(String email, String password) async {
    // 1. Set state ke loading
    state = const AsyncValue.loading();
    
    // 2. Jalankan fungsi login
    state = await AsyncValue.guard(() async {
      await _authService.signInWithEmailPassword(email, password);
    });

    // 3. Hasilnya:
    //    - Jika sukses, state akan jadi AsyncData(null)
    //    - Jika gagal, state akan jadi AsyncError(error)
  }

  Future<void> signUp(
    String email, 
    String password, 
    String nama, 
    String serviceId
  ) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      
      // LANGKAH 1: Buat user di Auth Service
      // (Sekarang kita panggil fungsi yang sudah 'bersih')
      final user = await _authService.signUpWithEmailPassword(
        email, 
        password,
      );

      // LANGKAH 2: Jika user berhasil dibuat, buat datanya di RTDB
      if (user != null) {
        // Buat modelnya DI SINI (di provider)
        PetugasModel petugasBaru = PetugasModel(
          uid: user.uid,
          nama: nama,
          email: email,
          serviceId: serviceId,
          status: 'offline',
        );

        // Panggil RtdbService
        await _rtdbService.createPetugasData(petugasBaru);
      } else {
        // Ini seharusnya tidak terjadi, tapi untuk jaga-jaga
        throw Exception("Gagal membuat user, user null.");
      }
    });
  }
  // --- BATAS MODIFIKASI ---
}