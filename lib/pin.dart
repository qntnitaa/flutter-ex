import 'package:act1tatak/widget/bottomNavbar.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PinScreen(),
    );
  }
}

class PinScreen extends StatefulWidget {
  @override
  _PinScreenState createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final TextEditingController inputPin = TextEditingController();
  var pin;

  data() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    String? _pin = prefs.getString('pin');
    setState(() {
      pin = _pin;
    });
  }

  @override
  void initState() {
    super.initState();
    data();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Enter PIN',
                      style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20.0),
                    Text(
                      'Please enter your PIN that you have created',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16.0),
                    ),
                    SizedBox(height: 8.0), 
                    FaIcon(
                      FontAwesomeIcons.lock,
                      size: 45,
                      color: Colors.red,
                    ),
                  ],
                ),
              ],
            ),
            
            SizedBox(height: 20.0),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 40.0),
              child: TextField(
                controller: inputPin,
                keyboardType: TextInputType.number,
                obscureText: true,
                // maxLength: 4,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24.0),
                // decoration: InputDecoration(
                //   border: OutlineInputBorder(),
                //   labelText: 'Enter PIN',
                // ),
              ),
            ),
            SizedBox(height: 20.0),
            Container(
              width: 100,
              height: 40,
              child: ElevatedButton(
                onPressed: () async {
                  if (inputPin.text == '2023') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Navbar(),
                      ),
                    );
                  } else {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text("Wrong Pin"),
                            content: Text("Silahkan Masukkan Pin Lagi"),
                            actions: [
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text("Oke"),
                              )
                            ],
                          );
                        });
                  }
                },
                child: Icon(
                  IconData(
                    0xe3b0,
                    fontFamily: 'MaterialIcons',
                  ),
                  color: Colors.white,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void sendPinToServer(String pin) async {
    var dio = Dio();
    try {
      Response response = await dio.post('https://example.com/unlock', data: {
        'pin': pin,
      });

      print('Server Response: ${response.data}');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('PIN is correct. Gembok unlocked!'),
          duration: Duration(seconds: 2),
        ),
      );
    } catch (error) {
      print('Error: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error unlocking gembok. Please try again.'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }
}