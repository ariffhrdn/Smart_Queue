import 'package:cloud_functions/cloud_functions.dart';

class FunctionsService {
  final FirebaseFunctions _functions = FirebaseFunctions.instance;

  // Skenario: Kios menekan tombol "Ambil Tiket CS"
  Future<String> getNewTicket(String serviceId) async {
    try {
      // 1. Tentukan nama fungsi yang akan dipanggil (kita buat di Firebase)
      final callable = _functions.httpsCallable('getNewTicket');
      
      // 2. Panggil fungsi & kirim data (layanan apa)
      final result = await callable.call({'serviceId': serviceId});

      // 3. Ambil nomor tiket dari balasan
      return result.data['ticketNumber'] as String;
    } catch (e) {
      // Tangani error jika fungsi gagal
      throw Exception('Gagal mengambil nomor antrean: $e');
    }
  }
}