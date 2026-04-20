import 'package:dio/dio.dart';
import 'dart:io';

class SmartRepositoryRepository {
  final Dio _dio = Dio(); // يفضل استخدامه من الـ Dependency Injection

  Future<void> uploadBugReport({
    required File file,
    required String type, // "video", "image", "audio"
    required Map<String, dynamic> extraData,
  }) async {
    try {
      String fileName = file.path.split('/').last;

      FormData formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(file.path, filename: fileName),
        "type": type,
        "device_info": extraData['device'],
        "app_version": extraData['version'],
        "last_endpoint": extraData['endpoint'],
      });

      // استبدل الرابط برابط السيرفر الخاص بـ Aljadco
      await _dio.post("https://api.aljadco.com/v1/support/report", data: formData);

    } catch (e) {
      rethrow;
    }
  }
}