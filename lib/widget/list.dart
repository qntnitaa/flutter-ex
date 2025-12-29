import 'package:flutter/material.dart';

bool ubah = true;
Center listproduk({required img, required desc}) {
  return Center(
    child: Column(
      children: [
        Center(
          child: Container(
            width: 350,
            decoration: BoxDecoration(
                color: Color.fromARGB(255, 144, 196, 137),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black,
                    blurRadius: 10,
                    offset: Offset(0, 0),
                    spreadRadius: -6,
                  )
                ]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 300,
                    height: 400,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: NetworkImage(img),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                Center(
                  child: Container(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          ubah = !ubah;
                        });
                      },
                      child: Container(
                        width: 150,
                        height: 25,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: !ubah ? Colors.blueAccent : Colors.white,
                        ),
                        child: Center(
                          child: Text(
                            'PLAY',
                            style: TextStyle(
                              color: !ubah ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                Center(
                  child: Container(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      desc,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 30,
        ),
      ],
    ),
  );
}

void setState(Null Function() param0) {}