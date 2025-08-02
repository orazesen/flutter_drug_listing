import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';

final _dio = Dio(BaseOptions(
  baseUrl: 'http://192.168.212.196:8000',
  contentType: 'application/json',
  headers: {
    'Accept': 'application/json,charset=utf-8',
  },
));

Future<void> main() async {
  print('Download started!');
  try {
    final response = await _dio.get('/api/items');

    if ((response.statusCode ?? 500) == 200) {
      final data = jsonDecode(response.data);
      final json = jsonEncode(data);

      final dataFile = File('assets/json/data.json');
      if (dataFile.existsSync()) {
        await dataFile.delete();
      }
      await dataFile.create(recursive: true);
      await dataFile.writeAsString(json);
      print('Download finished successfully!');
    } else {
      print('Something went wrong!');
    }
  } catch (e) {
    print(e);
  }
}
