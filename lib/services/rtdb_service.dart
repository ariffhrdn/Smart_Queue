import 'package:firebase_database/firebase_database.dart';
import 'package:smart_queue/models/petugas_model.dart';
import 'package:smart_queue/models/tiket_model.dart';

class RtdbService {
  final FirebaseDatabase _db = FirebaseDatabase.instance;

  // --- FUNGSI TULIS (WRITE/UPDATE) ---

  // Penyimpanan data petugas setelah registrasi
  Future<void> createPetugasData(PetugasModel petugas) async {
    try {
      // Ambil UID dari model
      String uid = petugas.uid;
      // Buat referensi ke node counters/UID_PETUGAS
      DatabaseReference ref = _db.ref('counters/$uid');
      
      // Gunakan .set() dan .toJson() dari model kita!
      await ref.set(petugas.toJson());
    } catch (e) {
      throw Exception('Gagal simpan data petugas: $e');
    }
  }

  // Skenario: Petugas mengubah statusnya (hanya update 1 field)
  Future<void> updatePetugasStatus(String uid, String status) async {
    try {
      DatabaseReference ref = _db.ref('counters/$uid');
      // Gunakan .update() untuk efisiensi
      await ref.update({'status': status});
    } catch (e) {
      throw Exception('Gagal update status: $e');
    }
  }

  // Skenario: Petugas "Panggil Berikutnya" (Multi-path update)
  Future<void> panggilTiket(TicketModel ticket, String counterName) async {
    try {
      // Ini adalah operasi atomik yang canggih
      final Map<String, Object?> updates = {};
      
      // 1. Update status tiket
      updates['/queues/${ticket.serviceId}/${ticket.id}/status'] = 'called';
      updates['/queues/${ticket.serviceId}/${ticket.id}/counterName'] = counterName;
      
      // 2. Update display board
      updates['/display_board/lastCalledTicket'] = ticket.ticketNumber;
      updates['/display_board/counterName'] = counterName;
      updates['/display_board/timestamp'] = ServerValue.timestamp;

      // Kirim semua update sekaligus
      await _db.ref().update(updates);
    } catch (e) {
      throw Exception('Gagal memanggil tiket: $e');
    }
  }

  // --- FUNGSI BACA (READ/STREAM) ---
  
  // Skenario: Mengambil data petugas saat login
  Future<PetugasModel?> getPetugasData(String uid) async {
    final snapshot = await _db.ref('counters/$uid').get();
    if (snapshot.exists) {
      // Ubah Map mentah jadi Model kita!
      return PetugasModel.fromJson(
          snapshot.value as Map<String, dynamic>, uid);
    }
    return null;
  }

  // Skenario: Mendengarkan daftar antrean (Caller)
  Stream<List<TicketModel>> getQueueStream(String serviceId) {
    final ref = _db.ref('queues/$serviceId').orderByChild('createdAt');
    return ref.onValue.map((event) {
      final List<TicketModel> tickets = [];
      if (event.snapshot.exists) {
        // Data dari RTDB adalah Map, kita ubah jadi List
        final data = event.snapshot.value as Map<String, dynamic>;
        data.forEach((key, value) {
          // 'key' adalah ID unik (-Nq...abc)
          // 'value' adalah datanya
          tickets.add(
              TicketModel.fromJson(value as Map<String, dynamic>, key));
        });
      }
      return tickets; // Provider akan menerima List<TicketModel> bersih
    });
  }
}