import 'package:flutter/material.dart';
import 'package:rey_test_app/common/const/constants.dart';
import 'package:rey_test_app/common/http/api_path.dart';
import 'package:rey_test_app/common/http/dio_instance.dart';
import 'package:rey_test_app/common/utils/global.dart';
import 'package:rey_test_app/models/living_style_model.dart';

abstract class ApiService {
  //
  Future<List<LivingStyleModel>> getTrips();
  //
  Future<List<LivingStyleModel>> getLivingStyles();
  //
  Future<List<LivingStyleModel>> getOtherExperiences();
  //
  Future<String?> getUserToken();
}

class ApiServiceImpl implements ApiService {
  static final ApiServiceImpl _instance = ApiServiceImpl._internal();
  ApiServiceImpl._internal();
  factory ApiServiceImpl() => _instance;

  //
  @override
  Future<List<LivingStyleModel>> getTrips() async {
    try {
      var response = await DioInstance.instance.get(path: ApiPath.trips);
      return _parseResponse(response);
    } on Exception catch (e) {
      debugPrint('getTrips error: $e');
      rethrow;
    }
  }

  @override
  Future<List<LivingStyleModel>> getLivingStyles() async {
    try {
      var response = await DioInstance.instance.get(path: ApiPath.livingStyle);
      return _parseResponse(response);
    } on Exception catch (e) {
      debugPrint('getLivingStyles error: $e');
      rethrow;
    }
  }

  @override
  Future<List<LivingStyleModel>> getOtherExperiences() async {
    try {
      var response = await DioInstance.instance.get(
        path: ApiPath.otherExperiences,
      );
      return _parseResponse(response);
    } on Exception catch (e) {
      debugPrint('getOtherExperiences error: $e');
      rethrow;
    }
  }

  /// Helper method to parse response safely
  List<LivingStyleModel> _parseResponse(var response) {
    var list = <LivingStyleModel>[];
    if (response.data == null) {
      debugPrint('Response data is null');
      return list;
    }

    try {
      // Handle both List and wrapped responses
      dynamic data = response.data;
      
      if (data is List<dynamic>) {
        list = data.map((e) => LivingStyleModel.fromJson(e as Map<String, dynamic>)).toList();
      } else if (data is Map<String, dynamic>) {
        // If wrapped in object, extract list
        debugPrint('Response is wrapped in object: ${data.keys}');
        // Try common wrapper keys: 'data', 'items', 'results'
        if (data.containsKey('data') && data['data'] is List) {
          list = (data['data'] as List<dynamic>)
              .map((e) => LivingStyleModel.fromJson(e as Map<String, dynamic>))
              .toList();
        } else {
          debugPrint('Could not find list in response object');
        }
      } else {
        debugPrint('Unexpected response type: ${data.runtimeType}');
      }
    } catch (e) {
      debugPrint('Error parsing response: $e');
      rethrow;
    }
    
    return list;
  }

  //
  @override
  Future<String?> getUserToken() async {
    String? token = GLOBAL.SP.getString(Constants.spToken);
    return token;
    
  }
}
