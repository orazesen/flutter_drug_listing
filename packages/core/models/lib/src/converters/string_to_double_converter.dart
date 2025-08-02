import 'package:freezed_annotation/freezed_annotation.dart';

class StringToDoubleConverter implements JsonConverter<double?, String>{
  const StringToDoubleConverter();

  @override
  double? fromJson(String json) {
    return double.tryParse(json);
  }

  @override
  String toJson(double? object) {
    return object.toString();
  }
} 
