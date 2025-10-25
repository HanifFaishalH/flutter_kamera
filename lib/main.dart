import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'widgets/takepicture_screen.dart';

Future<void> main() async {
  // Wajib sebelum menggunakan plugin kamera
  WidgetsFlutterBinding.ensureInitialized();

  // Ambil daftar kamera yang tersedia
  final cameras = await availableCameras();
  final firstCamera = cameras.first;

  // Jalankan aplikasi
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: TakePictureScreen(camera: firstCamera),
    ),
  );
}

