import 'package:bluetooth_classic/bluetooth_classic.dart';
import 'package:bluetooth_classic/models/device.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final BluetoothClassic bluetooth = BluetoothClassic();
  List<Device> devices = [];
  String? selectedDevice;

  void initState() {
    super.initState();
    _loadSelectedDevice();
    _scanDevices();
  }

  Future<void> _loadSelectedDevice() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      selectedDevice = prefs.getString("selected_device");
    });
  }

  Future<void> _saveSelectedDevice(String address) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("Selected Device", address);
    setState(() {
      selectedDevice = address;
    });
  }

  Future<void> _scanDevices() async {
    try {
      if (await Permission.bluetoothConnect.request().isGranted &&
          await Permission.bluetoothScan.request().isGranted) {
        List<Device> paired = await bluetooth.getPairedDevices();
        setState(() {
          devices = paired;
        });
      } else {
        print("Bluetooth Permission Not Granted");
      }
    } catch (e) {
      print("Error scan: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pilih Bluetooth Device")),
      body: devices.isEmpty
          ? const Center(child: Text("Tidak ada device yang ditemukan"))
          : ListView.builder(
              itemCount: devices.length,
              itemBuilder: (context, index) {
                final d = devices[index];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.bluetooth),
                    title: Text(d.name ?? "Unknown"),
                    subtitle: Text(d.address ?? "No Address"),
                    trailing: (selectedDevice == d.address)
                        ? const Icon(Icons.check, color: Colors.green)
                        : null,
                    onTap: () => _saveSelectedDevice(d.address!),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _scanDevices,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
