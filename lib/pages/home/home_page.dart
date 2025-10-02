import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:test_1/core/widgets/app_drawer.dart';
import 'package:test_1/services/api_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formKey = GlobalKey<FormState>();

  final waktuController = TextEditingController();
  final areaController = TextEditingController();
  final karyawanController = TextEditingController();
  final boxController = TextEditingController();
  final shiftController = TextEditingController();
  final produkController = TextEditingController();
  final hasilController = TextEditingController();

  String responseMessage = "";

  void handleSave() async {
    if (_formKey.currentState!.validate()) {
      String tanggal = DateFormat('yyyy-MM-dd').format(DateTime.now());
      String waktu = DateFormat('HH:mm:ss').format(DateTime.now());

      var result = await ApiService.savePenimbangan(
        tanggal: tanggal,
        waktu: waktu,
        areaTimbangan: areaController.text,
        namaKaryawan: karyawanController.text,
        nomorBox: boxController.text,
        shift: shiftController.text,
        produk: produkController.text,
        hasilTimbang: hasilController.text,
      );

      setState(() {
        responseMessage = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Input Penimbangan")),
      drawer: AppDrawer(),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: areaController,
                decoration: const InputDecoration(
                  labelText: "Area Penimbangan",
                ),
                validator: (v) => v!.isEmpty ? "Isi area timbangan" : null,
              ),
              TextFormField(
                controller: karyawanController,
                decoration: const InputDecoration(labelText: "Karyawan"),
                validator: (v) => v!.isEmpty ? "Isi karyawan" : null,
              ),
              TextFormField(
                controller: boxController,
                decoration: const InputDecoration(labelText: "Nomor Box"),
                validator: (v) => v!.isEmpty ? "Isi nomor box" : null,
              ),
              TextFormField(
                controller: shiftController,
                decoration: const InputDecoration(labelText: "Shift"),
                validator: (v) => v!.isEmpty ? "Isi shift" : null,
              ),
              TextFormField(
                controller: produkController,
                decoration: const InputDecoration(labelText: "Produk"),
                validator: (v) => v!.isEmpty ? "Isi produk" : null,
              ),
              TextFormField(
                controller: hasilController,
                decoration: const InputDecoration(labelText: "Hasil Timbang"),
                validator: (v) => v!.isEmpty ? "Isi hasil timbang" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: handleSave,
                icon: Icon(Icons.save),
                label: const Text("Save"),
              ),
              const SizedBox(height: 20),
              Text("Response: $responseMessage"),
            ],
          ),
        ),
      ),
    );
  }
}
