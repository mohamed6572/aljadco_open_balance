class DeviceDiagnosticsModel {
  final String platform;
  final String deviceName;
  final String osVersion;
  final String? browser;
  final String screenResolution;
  final String appVersion;
  final String? lastApiError;
  final String batteryState;
  final String networkLatency;

  DeviceDiagnosticsModel({
    required this.platform,
    required this.deviceName,
    required this.osVersion,
    this.browser,
    required this.screenResolution,
    required this.appVersion,
    this.lastApiError,
    required this.batteryState,
    required this.networkLatency,
  });

  // تحويل البيانات لـ Map عشان يتبعت للسيرفر عبر Dio
  Map<String, dynamic> toJson() {
    return {
      'platform': platform,
      'device_name': deviceName,
      'os_version': osVersion,
      'browser': browser,
      'resolution': screenResolution,
      'app_version': appVersion,
      'last_api_error': lastApiError,
      'battery_state': batteryState,
      'network_latency': networkLatency,
      'timestamp': DateTime.now().toIso8601String(),
    };
  }

  // إنشاء نموذج من JSON
  factory DeviceDiagnosticsModel.fromJson(Map<String, dynamic> json) {
    return DeviceDiagnosticsModel(
      platform: json['platform'] ?? '',
      deviceName: json['device_name'] ?? '',
      osVersion: json['os_version'] ?? '',
      browser: json['browser'],
      screenResolution: json['resolution'] ?? '',
      appVersion: json['app_version'] ?? '',
      lastApiError: json['last_api_error'],
      batteryState: json['battery_state'] ?? '',
      networkLatency: json['network_latency'] ?? '',
    );
  }

  // نسخة معدلة
  DeviceDiagnosticsModel copyWith({
    String? platform,
    String? deviceName,
    String? osVersion,
    String? browser,
    String? screenResolution,
    String? appVersion,
    String? lastApiError,
    String? batteryState,
    String? networkLatency,
  }) {
    return DeviceDiagnosticsModel(
      platform: platform ?? this.platform,
      deviceName: deviceName ?? this.deviceName,
      osVersion: osVersion ?? this.osVersion,
      browser: browser ?? this.browser,
      screenResolution: screenResolution ?? this.screenResolution,
      appVersion: appVersion ?? this.appVersion,
      lastApiError: lastApiError ?? this.lastApiError,
      batteryState: batteryState ?? this.batteryState,
      networkLatency: networkLatency ?? this.networkLatency,
    );
  }

  @override
  String toString() {
    return 'DeviceDiagnosticsModel('
        'platform: $platform, '
        'deviceName: $deviceName, '
        'osVersion: $osVersion, '
        'browser: $browser, '
        'screenResolution: $screenResolution, '
        'appVersion: $appVersion, '
        'lastApiError: $lastApiError, '
        'batteryState: $batteryState, '
        'networkLatency: $networkLatency'
        ')';
  }
}