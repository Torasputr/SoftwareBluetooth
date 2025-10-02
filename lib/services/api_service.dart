import "package:http/http.dart" as http;

class ApiService {
  static const String baseUrl = "https://ai-interskala.com/api";

  static Future<String> savePenimbangan({
    required String tanggal,
    required String waktu,
    required String areaTimbangan,
    required String namaKaryawan,
    required String nomorBox,
    required String shift,
    required String produk,
    required String hasilTimbang,
  }) async {
    try {
      var url = Uri.parse("$baseUrl/insert_penimbangan.php");
      var response = await http.post(
        url,
        body: {
          "tanggal": tanggal,
          "waktu": waktu,
          "area_timbangan": areaTimbangan,
          "nama_karyawan": namaKaryawan,
          "nomor_box": nomorBox,
          "shift": shift,
          "produk": produk,
          "hasil_timbang": hasilTimbang,
        },
      );

      if (response.statusCode == 200) {
        return response.body;
      } else {
        return "Failed: ${response.statusCode}";
      }
    } catch (e) {
      return "Error: $e";
    }
  }
}
