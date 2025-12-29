//Qunita Afif Mirror Khusnul
//1462100256

import 'package:act1tatak/page1.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Import shared_preferences

class register extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: MyForm(),
        ),
      ),
    );
  }
}

class MyForm extends StatefulWidget {
  @override
  _MyFormState createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _nbiController = TextEditingController();
  final _kelasController = TextEditingController();
  final _alamatController = TextEditingController();
  final _userController = TextEditingController();

  Future<void> _saveData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('nama', _namaController.text);
    prefs.setString('nbi', _nbiController.text);
    prefs.setString('kelas', _kelasController.text);
    prefs.setString('alamat', _alamatController.text);
    prefs.setString('user', _userController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 40,
          ),
          Image.asset(
            'assets/img/regis.PNG',
            scale: 6,
          ),
          SizedBox(height: 10),
          Text(
            'Welcome',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'Praktikum PAB 2023',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 20),
          TextFormField(
            controller: _namaController,
            decoration: InputDecoration(labelText: 'Nama'),
            validator: (value) {
              if (value!.isEmpty) {
                return 'Nama tidak boleh kosong';
              }
              return null;
            },
          ),
          SizedBox(height: 10),
          TextFormField(
            controller: _nbiController,
            decoration: InputDecoration(labelText: 'NBI'),
            validator: (value) {
              if (value!.isEmpty) {
                return 'NBI tidak boleh kosong';
              }
              return null;
            },
          ),
          SizedBox(height: 10),
          TextFormField(
            controller: _kelasController,
            decoration: InputDecoration(labelText: 'Kelas'),
            validator: (value) {
              if (value!.isEmpty) {
                return 'Kelas tidak boleh kosong';
              }
              return null;
            },
          ),
          SizedBox(height: 10),
          TextFormField(
            controller: _alamatController,
            decoration: InputDecoration(labelText: 'Alamat'),
            validator: (value) {
              if (value!.isEmpty) {
                return 'Alamat tidak boleh kosong';
              }
              return null;
            },
          ),
          SizedBox(height: 10),
          TextFormField(
            controller: _userController,
            decoration: InputDecoration(labelText: 'User Instagram'),
            validator: (value) {
              if (value!.isEmpty) {
                return 'User Instagram tidak boleh kosong';
              }
              return null;
            },
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              if (_formKey.currentState!.validate()) {
                await _saveData();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => page1()),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                    10), // Ubah angka ini sesuai keinginan Anda
              ),
              padding: EdgeInsets.symmetric(
                  vertical: 15,
                  horizontal: 80), // Sesuaikan ukuran sesuai keinginan Anda
              backgroundColor: const Color.fromARGB(255, 42, 156, 101),
            ),
            child: Text(
              'Daftar',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
