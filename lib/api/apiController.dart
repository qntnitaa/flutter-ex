import 'package:dio/dio.dart';

class ApiController {
  Future<List<dynamic>> getdatas() async {
    final response = await Dio()
        .get('https://jakpost.vercel.app/api/category/indonesia');

    final datas = response.data['posts'];

    return datas;
  }
}