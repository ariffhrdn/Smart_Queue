class TicketModel {
  final String id; // ID unik dari push() Firebase (misal "-Nq...abc")
  final String ticketNumber; // Nomor yang terlihat (misal "A001")
  final String serviceId;    // "CS" atau "TELLER"
  final String status;       // "waiting", "called", "finished"
  final int createdAt;       // Timestamp (untuk pengurutan)
  
  // Opsional, bisa null
  final String? counterName; // Siapa yang memanggil (misal "Loket 1")

  TicketModel({
    required this.id,
    required this.ticketNumber,
    required this.serviceId,
    required this.status,
    required this.createdAt,
    this.counterName,
  });

  // Penting! Mengubah Map dari Firebase menjadi objek TicketModel
  factory TicketModel.fromJson(Map<String, dynamic> json, String id) {
    return TicketModel(
      id: id,
      ticketNumber: json['ticketNumber'] ?? '??',
      serviceId: json['serviceId'] ?? 'unknown',
      status: json['status'] ?? 'waiting',
      createdAt: json['createdAt'] ?? 0,
      counterName: json['counterName'], // Boleh null
    );
  }

  // Penting! Mengubah objek TicketModel menjadi Map untuk disimpan ke Firebase
  Map<String, dynamic> toJson() {
    return {
      'ticketNumber': ticketNumber,
      'serviceId': serviceId,
      'status': status,
      'createdAt': createdAt,
      'counterName': counterName,
    };
  }
}