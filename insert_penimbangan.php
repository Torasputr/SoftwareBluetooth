<?php
$servername = "localhost";
$username = "aiic7958_tootnoot";
$password = "OogaBoogaBussinBussin";
$dbname = "aiic7958_test_bluetooth";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die(json_encode(["status" => "error", "message" => $conn->connect_error]));
}

$tanggal = $_POST["tanggal"];
$waktu = $_POST["waktu"];
$area_timbangan = $_POST["area_timbangan"];
$nama_karyawan = $_POST["nama_karyawan"];
$nomor_box = $_POST["nomor_box"];
$shift = $_POST["shift"];
$produk = $_POST["produk"];
$hasil_timbang = $_POST["hasil_timbang"];

$sql = "
    INSERT INTO penimbangan (tanggal, waktu, area_timbangan, nama_karyawan, nomor_box, shift, produk, hasil_timbang)
    values ('$tanggal', '$waktu', '$area_timbangan', '$nama_karyawan', '$nomor_box', '$shift', '$produk', '$hasil_timbang')
";

if ($conn->query($sql) === TRUE) {
    echo json_encode(["status" => "success"]);
} else {
    echo json_encode(["status" => "error", "message" => $conn->error]);
}

$conn->close();
?>