//Qunita Afif Mirror Khusnul
//1462100256

import 'package:act1tatak/page3.dart';
import 'package:flutter/material.dart';

class Page2 extends StatefulWidget {
  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 30,),
              Text('UNIQLO', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.red)),
              SizedBox(height: 15,),
              Image.asset("assets/img/Model2.jpg", height: 350, width: 250,),
              SizedBox(height: 30,),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (build) {
                        return Page3();
                      },
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(200,50),
                  backgroundColor: Colors.grey,
                  textStyle: TextStyle(fontSize: 25, color: Colors.black,),
                ),
                child: Text('Product'),
              ),
              SizedBox(height: 300),
            ],
          ),
        ),
      ),
    );
  }
}
