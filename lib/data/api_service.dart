import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:proaims_task/data/api_urls.dart';
import 'package:proaims_task/data/app_storage.dart';
import 'package:proaims_task/data/storage_service.dart';
import 'package:proaims_task/feature/common/baseurl.dart';



enum Method { get, post, patch, delete }

class ApiDio {
  static final Dio dio = Dio();

  // Get headers dynamically from SharedPreferences
  static Future<Map<String, String>> _getHeaders() async {
    final token = LocalStorage.read(AppStorageConst.accesstocken) ?? '';
    log("Access Token: $token");

    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  static Future<Map<String, dynamic>>? call({
    required String endPoint,
    required Method method,
    Map<String, dynamic>? queryParameters,
    Object? body,
    int expectedStatusCode = 200,
    Map<String, String>? headers,
    bool isAuthFunction = false,
  }) async {
    try {
      final url = '${AppUrls.baseUrl}$endPoint';
      final mergedHeaders = headers ?? await _getHeaders();

      log("$url (${method.name.toUpperCase()})\n$body");

      final response = await dio.request(
        url,
        data: body,
        queryParameters: queryParameters,
        options: Options(
          method: method.name.toUpperCase(),
          headers: mergedHeaders,
        ),
      );

      log("Response: ${response.data}");
      log("Status Code: ${response.statusCode}");

      if (response.statusCode == expectedStatusCode ||response.statusCode == 200 ) {
        return {"error": false,"code":response.statusCode, "data": response.data};
      } else {
        return {
          "error": true,
          "code":response.statusCode,
          "msg": "Unexpected status code: ${response.statusCode}",
        };
      }
    } on SocketException {
      return {"error": true,"code":400, "msg": "No Internet Connection"};
    } on DioException catch (e) {
      log("DioException: ${e.message}");
      log("DioException Response: ${e.response?.data}");
      log("DioException Status Code: ${e.response?.statusCode}");
      String errorMsg = "Something went wrong";
      if (e.response?.data is Map &&
          (e.response?.data as Map).containsKey('message')) {
        errorMsg = e.response?.data['message'];
      }
      // if (e.response?.statusCode == 401 && !isAuthFunction) {
      //   Get.offAll(() => SessionExpiredScreen());
      // }
      return {"error": true,"code":400, "msg": errorMsg};
    } catch (e) {
      return {"error": true,"code":400, "msg": "Unexpected error: $e"};
    }
  }

  static Future<Response?> downloadFile({required String endPoint}) async {
    try {
      final url = '${AppUrls.baseUrl}$endPoint';
      final headers = await _getHeaders();

      log("Downloading from: $url");

      final response = await dio.get(
        url,
        options: Options(
          headers: headers,
          responseType: ResponseType.bytes, // Important for file
        ),
      );

      if (response.statusCode == 200) {
        log("File download success. Size: ${response.data.length}");
        return response;
      } else {
        log("Failed to download file. Status: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      log("Download file error: $e");
      return null;
    }
  }
}