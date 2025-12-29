import 'package:act1tatak/api/apiController.dart';
import 'package:act1tatak/widget/list.dart';
import 'package:flutter/material.dart';

class Page3 extends StatefulWidget {
  @override
  State<Page3> createState() => _page3State();
}

class _page3State extends State<Page3> {
  bool ubah = false;

   var _data;

  @override
  void initState() {
    _data = ApiController().getdatas();
    super.initState();
  }

 @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
              FutureBuilder<List<dynamic>>(
                future: _data,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    print('ini data ${snapshot.data}');
                    return SizedBox(
                      width: 400,
                      height: 685,
                      child: ListView.builder(
                        itemCount: snapshot.data!.length,
                        itemBuilder: (context, index) {
                          return listproduk(
                            img:
                                '${snapshot.data![index]['image']}',
                            desc: snapshot.data![index]['headline'],
                          );
                        },
                      ),
                    );
                  } else {
                    return Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ),
                    );
                  }
                },
              ),
        ],
      ),
    );
  }

  Widget _buildListItem({
    required String imagePath,
    required String description,
    required double imageHeight,
    required double imageWidth,
  }) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Row(
          children: [
            Image.asset(imagePath, height: imageHeight, width: imageWidth,
            ),

            SizedBox(width: 16),
            Expanded(
              child: Text(description,style: TextStyle(fontSize: 16,fontFamily: 'Monospace', )),
            ),
          ],
        ),
      ),
    );
  }
}