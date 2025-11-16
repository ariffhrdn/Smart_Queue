class PetugasModel {
  final String uid;       // ID dari Firebase Auth
  final String nama;
  final String email;
  final String serviceId; // Layanan yang dia tangani (misal "CS")
  final String status;    // "online" atau "offline"

  PetugasModel({
    required this.uid,
    required this.nama,
    required this.email,
    required this.serviceId,
    required this.status,
  });

  // copyWith: Sangat berguna untuk state management (membuat salinan)
  PetugasModel copyWith({
    String? nama,
    String? serviceId,
    String? status,
  }) {
    return PetugasModel(
      uid: this.uid,
      email: this.email,
      nama: nama ?? this.nama,
      serviceId: serviceId ?? this.serviceId,
      status: status ?? this.status,
    );
  }

  // Mengubah Map dari Firebase menjadi objek PetugasModel
  factory PetugasModel.fromJson(Map<String, dynamic> json, String uid) {
    return PetugasModel(
      uid: uid, // Kita teruskan UID dari key-nya
      nama: json['nama'] ?? 'Tanpa Nama',
      email: json['email'] ?? '',
      serviceId: json['serviceId'] ?? 'Unassigned',
      status: json['status'] ?? 'offline',
    );
  }

  // Penting! Mengubah objek PetugasModel menjadi Map untuk disimpan ke Firebase
  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'email': email,
      'serviceId': serviceId,
      'status': status,
    };
    // Perhatikan: Kita tidak menyimpan UID di dalam data,
    // karena UID sudah menjadi "nama file" (key) di databasenya.
  }
}