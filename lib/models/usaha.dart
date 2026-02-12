class Usaha {
  final int id;
  final String namaUsaha;
  final String kategori;
  final String kodeKategori;

  Usaha({
    required this.id,
    required this.namaUsaha,
    required this.kategori,
    required this.kodeKategori,
  });

  factory Usaha.fromJson(Map<String, dynamic> json) {
    return Usaha(
      id: json['id'],
      namaUsaha: json['nama_usaha'],
      kategori: json['kategori'],
      kodeKategori: json['kode_kategori'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama_usaha': namaUsaha,
      'kategori': kategori,
      'kode_kategori': kodeKategori,
    };
  }

  String get labelPendapatan {
    switch (kategori) {
      case 'perdagangan':
        return 'Omset';
      case 'manufaktur':
        return 'Nilai Produksi';
      case 'jasa':
        return 'Pendapatan Jasa';
      default:
        return 'Pendapatan';
    }
  }

  String get fullName {
    return '$namaUsaha ($kodeKategori)';
  }
}