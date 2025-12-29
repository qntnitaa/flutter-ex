//Qunita Afif Mirror Khusnul
//1462100256

import 'package:act1tatak/Register.dart';
import 'package:act1tatak/pin.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class page1 extends StatefulWidget {
  @override
  State<page1> createState() => _page1State();
}

class _page1State extends State<page1> {
  String _nbi = '';
  String _nama = '';

  @override
  void initState() {
    super.initState();
    readFromSharedPreferences();
  }

  Future<void> readFromSharedPreferences() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _nbi = prefs.getString('nbi') ?? ''; // Jika tidak ada data, gunakan nilai default (kosong)
      _nama = prefs.getString('nama') ?? ''; // Jika tidak ada data, gunakan nilai default (kosong)
    });
  }

  Future<void> removeFromSharedPreferences() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('nbi');
    await prefs.remove('nama');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('Welcome to', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30)),
            Text('PRAKTIKUM PAB 2023', style: TextStyle(fontSize: 30)),
            SizedBox(height: 45),
            Text('$_nbi', style: TextStyle(fontSize: 20)),
            SizedBox(height: 45),
            Image.asset("assets/img/fox.jpg", height: 250, width: 250,),
            SizedBox(height: 10),
            Text('$_nama', style: TextStyle(fontSize: 20)),
            SizedBox(height: 50),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (build) {
                      return PinScreen();
                    },
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(150, 50),
                backgroundColor: const Color.fromARGB(255, 255, 102, 0),
                textStyle: TextStyle(fontSize: 20,),
              ),
              child: Text('Masuk'),
            ),

          ],
        ),
      ),
    );
  }
}
