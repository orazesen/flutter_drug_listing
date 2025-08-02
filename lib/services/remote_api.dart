import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:models/models.dart';

const String _tag = 'RemoteApi';

@singleton
class RemoteApi {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'http://192.168.1.105:8000',
    contentType: 'application/json',
  ));

  Future<List<DrugModel>> getDrugs() async {
    try {
      final response = await _dio.get('/api/items');

      if ((response.statusCode ?? 500) == 200) {
        final data = response.data;

        final list = data as List;

        return list.map((e) => DrugModel.fromJson(e)).toList();
      } else {
        log('Something went wrong!', name: _tag);
        return [];
      }
    } catch (e) {
      log('Something went wrong!', error: e, name: _tag);
      rethrow;
    }
  }
}
