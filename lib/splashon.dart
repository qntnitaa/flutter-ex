import 'dart:async';
import 'dart:math';
import 'package:act1tatak/Register.dart';
import 'package:act1tatak/page1.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    startTimer();
    // checkLoginStatus();
  }

  void startTimer() {
    // Timer untuk menunggu 3 detik sebelum navigasi ke halaman berikutnya
    Timer(Duration(seconds: 3), () {
      checkLoginStatus();
    });
  }

  Future<void> checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? nama = prefs.getString('nama');
    String? nbi = prefs.getString('nbi');
    String? kelas = prefs.getString('kelas');
    String? alamat = prefs.getString('alamat');
    String? user = prefs.getString('user');

    if (nama != null &&
        nbi != null &&
        kelas != null &&
        alamat != null &&
        user != null) {
      // Jika semua data sudah tersimpan, navigate ke halaman home
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => page1()),
      );
    } else {
      // Jika belum ada data tersimpan, navigate ke halaman register
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => register()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Color(0xFF01500D), // Background color
        child: Center(
          child: Column(
            children: [
              ImageRepeater(),
              Image.asset('assets/img/bg.png'),
              Text('PRAKTIKUM PAB 2023', style: TextStyle(color: Colors.white),),
            ],
          ),
        ),
      ),
    );
  }
}

class ImageRepeater extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: List.generate(
        50, // Ganti dengan jumlah perulangan yang diinginkan
        (index) {
          double left = Random().nextDouble() * 700; // Ganti sesuai kebutuhan
          double top = Random().nextDouble() * 700; // Ganti sesuai kebutuhan

          return Positioned(
            left: left,
            top: top,
            child: Image.asset(
              'assets/img/bg2.png', // Ganti dengan path asset yang benar
              width: 50, // Ganti sesuai kebutuhan
              height: 50, // Ganti sesuai kebutuhan
            ),
          );
        },
      ),
    );
  }
}
