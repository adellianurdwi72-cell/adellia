import 'package:flutter/material.dart';
import 'student_model.dart';

class StudentFormPage extends StatefulWidget {
  final void Function(Student) onSubmit;
  final Student? existing;

  const StudentFormPage({super.key, required this.onSubmit, this.existing});

  @override
  State<StudentFormPage> createState() => _StudentFormPageState();
}

class _StudentFormPageState extends State<StudentFormPage> {
  int _currentStep = 0;

  // Keys
  final _formKeyStep1 = GlobalKey<FormState>();
  final _formKeyStep2 = GlobalKey<FormState>();
  final _formKeyStep3 = GlobalKey<FormState>();

  // Controllers Data Diri
  final nisnCtrl = TextEditingController();
  final namaCtrl = TextEditingController();
  String? jk;
  String? agama;
  final ttlCtrl = TextEditingController();
  final nikCtrl = TextEditingController();
  final hpCtrl = TextEditingController();

  // Controllers Alamat
  final jalanCtrl = TextEditingController();
  final rtRwCtrl = TextEditingController();
  final dusunCtrl = TextEditingController();
  final desaCtrl = TextEditingController();
  final kecamatanCtrl = TextEditingController();
  final kabupatenCtrl = TextEditingController();
  final provinsiCtrl = TextEditingController();
  final kodePosCtrl = TextEditingController();

  // Controllers Orang Tua/Wali
  final ayahCtrl = TextEditingController();
  final ibuCtrl = TextEditingController();
  final waliCtrl = TextEditingController();
  final alamatOrtuCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.existing != null) {
      final s = widget.existing!;
      nisnCtrl.text = s.nisn;
      namaCtrl.text = s.namaLengkap;
      jk = s.jenisKelamin;
      agama = s.agama;
      ttlCtrl.text = s.tempatTanggalLahir;
      nikCtrl.text = s.nik;
      hpCtrl.text = s.noHp;

      jalanCtrl.text = s.jalan;
      rtRwCtrl.text = s.rtRw;
      dusunCtrl.text = s.dusun;
      desaCtrl.text = s.desa;
      kecamatanCtrl.text = s.kecamatan;
      kabupatenCtrl.text = s.kabupaten;
      provinsiCtrl.text = s.provinsi;
      kodePosCtrl.text = s.kodePos;

      ayahCtrl.text = s.namaAyah;
      ibuCtrl.text = s.namaIbu;
      waliCtrl.text = s.namaWali ?? "";
      alamatOrtuCtrl.text = s.alamatOrtu;
    }
  }

  void _save() {
    final s = Student(
      id: widget.existing?.id,
      nisn: nisnCtrl.text,
      namaLengkap: namaCtrl.text,
      jenisKelamin: jk ?? "",
      agama: agama ?? "",
      tempatTanggalLahir: ttlCtrl.text,
      nik: nikCtrl.text,
      noHp: hpCtrl.text,
      jalan: jalanCtrl.text,
      rtRw: rtRwCtrl.text,
      dusun: dusunCtrl.text,
      desa: desaCtrl.text,
      kecamatan: kecamatanCtrl.text,
      kabupaten: kabupatenCtrl.text,
      provinsi: provinsiCtrl.text,
      kodePos: kodePosCtrl.text,
      namaAyah: ayahCtrl.text,
      namaIbu: ibuCtrl.text,
      namaWali: waliCtrl.text,
      alamatOrtu: alamatOrtuCtrl.text,
    );

    widget.onSubmit(s);
    Navigator.pop(context, true); // kirim sinyal balik ke HomePage
  }

  bool _validateStep(int step) {
    switch (step) {
      case 0:
        return _formKeyStep1.currentState!.validate();
      case 1:
        return _formKeyStep2.currentState!.validate();
      case 2:
        return _formKeyStep3.currentState!.validate();
      default:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existing == null ? "Form Pendaftaran" : "Edit Data"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Stepper(
        type: StepperType.horizontal,
        currentStep: _currentStep,
        onStepContinue: () {
          if (_currentStep < 3) {
            if (_validateStep(_currentStep)) {
              setState(() => _currentStep += 1);
            }
          } else {
            _save();
          }
        },
        onStepCancel: () {
          if (_currentStep > 0) {
            setState(() => _currentStep -= 1);
          } else {
            Navigator.pop(context);
          }
        },
        steps: [
          // STEP 1 - DATA DIRI
          Step(
            title: const Text("Data Diri"),
            isActive: _currentStep >= 0,
            content: Form(
              key: _formKeyStep1,
              child: Column(
                children: [
                  TextFormField(
                    controller: nisnCtrl,
                    decoration: const InputDecoration(
                      labelText: "NISN",
                      icon: Icon(Icons.badge),
                    ),
                    validator: (v) => v == null || v.isEmpty ? "Wajib diisi" : null,
                  ),
                  TextFormField(
                    controller: namaCtrl,
                    decoration: const InputDecoration(
                      labelText: "Nama Lengkap",
                      icon: Icon(Icons.person),
                    ),
                    validator: (v) => v == null || v.isEmpty ? "Wajib diisi" : null,
                  ),
                  DropdownButtonFormField<String>(
                    value: jk,
                    items: ["Laki-laki", "Perempuan"]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    decoration: const InputDecoration(
                      labelText: "Jenis Kelamin",
                      icon: Icon(Icons.people),
                    ),
                    onChanged: (v) => setState(() => jk = v),
                    validator: (v) => v == null ? "Pilih jenis kelamin" : null,
                  ),
                  DropdownButtonFormField<String>(
                    value: agama,
                    items: ["Islam", "Kristen", "Katolik", "Hindu", "Budha", "Lainnya"]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    decoration: const InputDecoration(
                      labelText: "Agama",
                      icon: Icon(Icons.account_balance),
                    ),
                    onChanged: (v) => setState(() => agama = v),
                    validator: (v) => v == null ? "Pilih agama" : null,
                  ),
                  TextFormField(
                    controller: ttlCtrl,
                    decoration: const InputDecoration(
                      labelText: "Tempat, Tanggal Lahir",
                      icon: Icon(Icons.cake),
                    ),
                  ),
                  TextFormField(
                    controller: nikCtrl,
                    decoration: const InputDecoration(
                      labelText: "NIK",
                      icon: Icon(Icons.credit_card),
                    ),
                  ),
                  TextFormField(
                    controller: hpCtrl,
                    decoration: const InputDecoration(
                      labelText: "No HP",
                      icon: Icon(Icons.phone),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // STEP 2 - ALAMAT
          Step(
            title: const Text("Alamat"),
            isActive: _currentStep >= 1,
            content: Form(
              key: _formKeyStep2,
              child: Column(
                children: [
                  TextFormField(
                    controller: jalanCtrl,
                    decoration: const InputDecoration(
                      labelText: "Jalan",
                      icon: Icon(Icons.home),
                    ),
                  ),
                  TextFormField(
                    controller: rtRwCtrl,
                    decoration: const InputDecoration(labelText: "RT/RW"),
                  ),
                  TextFormField(
                    controller: dusunCtrl,
                    decoration: const InputDecoration(labelText: "Dusun"),
                  ),
                  TextFormField(
                    controller: desaCtrl,
                    decoration: const InputDecoration(labelText: "Desa"),
                  ),
                  TextFormField(
                    controller: kecamatanCtrl,
                    decoration: const InputDecoration(labelText: "Kecamatan"),
                  ),
                  TextFormField(
                    controller: kabupatenCtrl,
                    decoration: const InputDecoration(labelText: "Kabupaten"),
                  ),
                  TextFormField(
                    controller: provinsiCtrl,
                    decoration: const InputDecoration(labelText: "Provinsi"),
                  ),
                  TextFormField(
                    controller: kodePosCtrl,
                    decoration: const InputDecoration(labelText: "Kode Pos"),
                  ),
                ],
              ),
            ),
          ),

          // STEP 3 - ORANG TUA
          Step(
            title: const Text("Orang Tua"),
            isActive: _currentStep >= 2,
            content: Form(
              key: _formKeyStep3,
              child: Column(
                children: [
                  TextFormField(
                    controller: ayahCtrl,
                    decoration: const InputDecoration(
                      labelText: "Nama Ayah",
                      icon: Icon(Icons.male),
                    ),
                  ),
                  TextFormField(
                    controller: ibuCtrl,
                    decoration: const InputDecoration(
                      labelText: "Nama Ibu",
                      icon: Icon(Icons.female),
                    ),
                  ),
                  TextFormField(
                    controller: waliCtrl,
                    decoration: const InputDecoration(
                      labelText: "Nama Wali (Opsional)",
                      icon: Icon(Icons.person_outline),
                    ),
                  ),
                  TextFormField(
                    controller: alamatOrtuCtrl,
                    decoration: const InputDecoration(
                      labelText: "Alamat Orang Tua/Wali",
                      icon: Icon(Icons.location_on),
                    ),
                  ),
                ],
              ),
            ),
          ),

         
           // STEP 4 - KONFIRMASI
          Step(
            title: const Text("Selesai"),
            isActive: _currentStep >= 3,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Periksa kembali data Anda:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text("Nama: ${namaCtrl.text}"),
                Text("NISN: ${nisnCtrl.text}"),
                Text("JK: $jk"),
                Text("Agama: $agama"),
                Text("Alamat: ${jalanCtrl.text}, ${desaCtrl.text}"),
                const SizedBox(height: 16),
                const Text(
                  "Klik tombol LANJUT untuk menyimpan data",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ]
      ),
    );
  }
}
