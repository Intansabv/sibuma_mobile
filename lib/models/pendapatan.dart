import 'package:intl/intl.dart';

class Pendapatan {
  final int id;
  final int usahaId;
  final double jumlah;
  final String bulan;
  final String? catatan;
  final DateTime? createdAt;

  Pendapatan({
    required this.id,
    required this.usahaId,
    required this.jumlah,
    required this.bulan,
    this.catatan,
    this.createdAt,
  });

  factory Pendapatan.fromJson(Map<String, dynamic> json) {
    return Pendapatan(
      id: json['id'],
      usahaId: json['usaha_id'],
      jumlah: double.parse(json['jumlah'].toString()),
      bulan: json['bulan'],
      catatan: json['catatan'] != null ? json['catatan']['isi_catatan'] : null,
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'usaha_id': usahaId,
      'jumlah': jumlah,
      'bulan': bulan,
      'catatan': catatan,
    };
  }

  String get formattedJumlah {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return formatter.format(jumlah);
  }

  String get formattedBulan {
    try {
      final date = DateTime.parse('$bulan-01');
      return DateFormat('MMMM yyyy', 'id_ID').format(date);
    } catch (e) {
      return bulan;
    }
  }

  String get shortBulan {
    try {
      final date = DateTime.parse('$bulan-01');
      return DateFormat('MMM yyyy', 'id_ID').format(date);
    } catch (e) {
      return bulan;
    }
  }
}
