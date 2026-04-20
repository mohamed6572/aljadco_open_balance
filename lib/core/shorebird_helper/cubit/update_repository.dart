import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:aljadco_open_balance/models/apks_model.dart';

/// Repository for fetching app version from custom API
class UpdateRepository {
  final String apiUrl = 'https://innovationksa.ddns.net:5103/GetAppVersion';
  final String allApkDataUrl = 'https://innovationksa.ddns.net:5103/GetAllApkData';

  String _normalizeVersion(String version) {
    return version.replaceAll('V', '').replaceAll('v', '').trim();
  }

  Future<String?> _fetchApkUrlForVersion(String latestVersion) async {
    final url = Uri.parse(allApkDataUrl);
    final requestBody = {
      'userName': 'Admin',
      'password': 'Admin1',
    };

    print('🔄 [UpdateRepository] Fetching APK list from: $url');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(requestBody),
    ).timeout(
      const Duration(seconds: 30),
      onTimeout: () => throw Exception('APK request timeout'),
    );

    print('📨 [UpdateRepository] APK Status: ${response.statusCode}');

    if (response.statusCode != 200) {
      throw Exception('APK request failed with status: ${response.statusCode}');
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final apksModel = ApksModel.fromJson(decoded);
    final list = apksModel.obj?.data ?? <ApksData>[];

    final normalizedLatest = _normalizeVersion(latestVersion);

    for (final item in list) {
      final itemVersion = _normalizeVersion(item.appApkVersion ?? '');
      final itemUrl = (item.appApkUrl ?? '').trim();

      if (itemVersion == normalizedLatest && itemUrl.isNotEmpty) {
        print('✅ [UpdateRepository] Matched APK URL for version $normalizedLatest: $itemUrl');
        return itemUrl;
      }
    }

    print('ℹ️ [UpdateRepository] No matching APK URL found for version: $normalizedLatest');
    return null;
  }

  /// Fetch app version and mandatory update flag from custom API
  /// Returns: {
  ///   'AppVersion': '1.2.3',
  ///   'MustUpdateVersion': false,
  ///   'ApkUrl': 'https://...apk' // optional, resolved from GetAllApkData
  /// }
  /// Throws: Exception if request fails or data is missing
  Future<Map<String, dynamic>> fetchRemoteVersion(String code) async {
    if (code.trim().isEmpty) {
      throw Exception('Code is empty');
    }

    final url = Uri.parse('$apiUrl?code=$code');

    print('🔄 [UpdateRepository] Fetching version from: $url');

    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
      ).timeout(
        const Duration(seconds: 30),
        onTimeout: () => throw Exception('Request timeout'),
      );

      print('📨 [UpdateRepository] Status: ${response.statusCode}');
      print('📨 [UpdateRepository] Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        final obj = data['Obj'];
        final appVersion = obj?['AppVersion']?.toString();
        final mustUpdateVersion = obj?['MustUpdateVersion'];

        if (appVersion == null) {
          throw Exception('AppVersion not found in response');
        }
        if (mustUpdateVersion == null) {
          throw Exception('MustUpdateVersion not found in response');
        }

        // Normalize version (e.g., "V1.2.3" -> "1.2.3")
        final version = _normalizeVersion(appVersion);
        String? apkUrl;

        try {
          apkUrl = await _fetchApkUrlForVersion(version);
        } catch (apkError) {
          // Do not fail update checks when APK URL resolution fails.
          print('⚠️ [UpdateRepository] Failed to resolve APK URL: $apkError');
        }

        print('✅ [UpdateRepository] Success! AppVersion: $version, MustUpdate: $mustUpdateVersion');

        return {
          'AppVersion': version,
          'MustUpdateVersion': mustUpdateVersion,
          'ApkUrl': apkUrl,
        };
      } else {
        throw Exception('Request failed with status: ${response.statusCode}');
      }
    } catch (e, s) {
      print('🚨 [UpdateRepository] Exception: $e');
      print('📍 [UpdateRepository] StackTrace: $s');
      rethrow;
    }
  }
}

