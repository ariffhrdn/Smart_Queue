class ServiceModel {
  final String id;            // "CS" atau "TELLER"
  final String nama;          // "Customer Service"
  final String prefix;        // "A"
  final int currentNumber; // Nomor terakhir

  ServiceModel({
    required this.id,
    required this.nama,
    required this.prefix,
    required this.currentNumber,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json, String id) {
    return ServiceModel(
      id: id,
      nama: json['nama'] ?? 'Layanan',
      prefix: json['prefix'] ?? 'X',
      currentNumber: json['currentNumber'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'prefix': prefix,
      'currentNumber': currentNumber,
    };
  }
}