//Qunita Afif Mirror Khusnul
//1462100256

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class Page4 extends StatefulWidget {
  @override
  State<Page4> createState() => _Page4State();
}

class _Page4State extends State<Page4> {
  String _nbi = '';
  String _nama = '';
  String _kelas = '';
  String _alamat = '';
  String _user = '';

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
      _kelas = prefs.getString('kelas') ?? '';
      _alamat = prefs.getString('alamat') ?? '';
      _user = prefs.getString('user') ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Profile Title
          Center(
            child: Text(
              'Profile',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 16),

          // Circular Profile Picture
          Center(
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/img/fox.jpg'),
              radius: 50,
            ),
          ),
          SizedBox(height: 10),
              _buildProfileItem(Icons.person, 'Nama', '$_nama'),
              _buildProfileItem(Icons.phone, 'NBI', '$_nbi'),
              _buildProfileItem(Icons.class_, 'Kelas', '$_kelas'),
              _buildProfileItem(Icons.location_on, 'Alamat', '$_alamat'),
              _buildProfileItem(Icons.link, 'User Instagram', '$_user'),
              SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String label, String value) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon),
          title: Text(
            label,
            style: TextStyle(fontSize: 18),
          ),
          subtitle: Text(
            value,
            style: TextStyle(fontSize: 18),
          ),
        ),
        Divider(),
      ],
    );
  }
}
