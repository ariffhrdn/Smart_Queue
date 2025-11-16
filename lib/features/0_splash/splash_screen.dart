import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_queue/providers/auth_provider.dart';
import 'package:smart_queue/features/1_kios/kios_home_screen.dart';
import 'package:smart_queue/features/2_caller/caller_dashboard_screen.dart';

// Kita pakai ConsumerWidget untuk bisa "listen" ke provider
class SplashScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    // "watch" provider status login
    final authState = ref.watch(authStateProvider);
    
    // authState adalah AsyncValue, punya 3 state: data, loading, error
    return authState.when(
      // 1. Saat stream masih mengecek (pertama kali)
      loading: () => Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      
      // 2. Saat stream error
      error: (error, stackTrace) => Scaffold(
        body: Center(child: Text('Error: $error')),
      ),
      
      // 3. Saat kita dapat data
      data: (user) {
        // INI LOGIKA UTAMANYA:
        if (user == null) {
          // Jika tidak ada user login, tampilkan KIOS
          return KiosHomeScreen();
        } else {
          // Jika ADA user login, tampilkan DASBOR CALLER
          return CallerDashboardScreen();
        }
      },
    );
  }
}