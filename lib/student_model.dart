class Student {
  int? id;
  String nisn;
  String namaLengkap;
  String jenisKelamin;
  String agama;
  String tempatTanggalLahir;
  String nik;
  String noHp;
  String jalan;
  String rtRw;
  String dusun;
  String desa;
  String kecamatan;
  String kabupaten;
  String provinsi;
  String kodePos;
  String namaAyah;
  String namaIbu;
  String? namaWali;
  String alamatOrtu;

  Student({
    this.id,
    required this.nisn,
    required this.namaLengkap,
    required this.jenisKelamin,
    required this.agama,
    required this.tempatTanggalLahir,
    required this.nik,
    required this.noHp,
    required this.jalan,
    required this.rtRw,
    required this.dusun,
    required this.desa,
    required this.kecamatan,
    required this.kabupaten,
    required this.provinsi,
    required this.kodePos,
    required this.namaAyah,
    required this.namaIbu,
    this.namaWali,
    required this.alamatOrtu,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nisn': nisn,
      'namaLengkap': namaLengkap,
      'jenisKelamin': jenisKelamin,
      'agama': agama,
      'tempatTanggalLahir': tempatTanggalLahir,
      'nik': nik,
      'noHp': noHp,
      'jalan': jalan,
      'rtRw': rtRw,
      'dusun': dusun,
      'desa': desa,
      'kecamatan': kecamatan,
      'kabupaten': kabupaten,
      'provinsi': provinsi,
      'kodePos': kodePos,
      'namaAyah': namaAyah,
      'namaIbu': namaIbu,
      'namaWali': namaWali,
      'alamatOrtu': alamatOrtu,
    };
  }

  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      id: map['id'],
      nisn: map['nisn'],
      namaLengkap: map['namaLengkap'],
      jenisKelamin: map['jenisKelamin'],
      agama: map['agama'],
      tempatTanggalLahir: map['tempatTanggalLahir'],
      nik: map['nik'],
      noHp: map['noHp'],
      jalan: map['jalan'],
      rtRw: map['rtRw'],
      dusun: map['dusun'],
      desa: map['desa'],
      kecamatan: map['kecamatan'],
      kabupaten: map['kabupaten'],
      provinsi: map['provinsi'],
      kodePos: map['kodePos'],
      namaAyah: map['namaAyah'],
      namaIbu: map['namaIbu'],
      namaWali: map['namaWali'],
      alamatOrtu: map['alamatOrtu'],
    );
  }
}
