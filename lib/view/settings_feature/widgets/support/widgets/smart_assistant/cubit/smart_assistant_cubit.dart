import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/settings_feature/widgets/support/widgets/smart_assistant/cubit/smart_assistant_state.dart';
import 'package:battery_plus/battery_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:image/image.dart' as img;
import '../../../../../../../core/network/remote/dio_service.dart';
import '../models/device_info_model.dart';
import '../repository/smart_assistant_repository.dart';


class SmartAssistantCubit extends Cubit<SmartAssistantState> {
  final SmartRepositoryRepository _repository = SmartRepositoryRepository();

  SmartAssistantCubit() : super(SmartAssistantIniteState());

  // ✅ Use global controllers from AppShell — no local controllers needed
  // appScreenshotController     → for shot()
  // appScreenRecorderController → for record()

  final AudioRecorder audioRecorder = AudioRecorder();
  final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

  bool isRecordingScreen = false;
  bool isRecordingAudio = false;
  bool isActionInProgress = false;

  // ── 1. Screenshot ────────────────────────────────────────────────────────
  Future<void> shot() async {
    if (isClosed) return;
    emit(SmartAssistantLoading());
    try {
      final image = await appScreenshotController.capture(pixelRatio: 2.0);
      if (isClosed) return;
      if (image != null) {
        emit(SmartAssistantScreenshotReady(image));
      } else {
        emit(SmartAssistantError("فشل التقاط الصورة"));
      }
    } catch (e) {
      if (!isClosed) emit(SmartAssistantError("فشل التقاط الصورة: $e"));
    }
  }

  // ── 2. Screen recording ──────────────────────────────────────────────────
  Future<void> record() async {
    if (isClosed) return;
    try {
      if (!isRecordingScreen) {
        // ✅ Start recording via the global controller
        appScreenRecorderController.start();
        isRecordingScreen = true;
        emit(ScreenRecordingState(true));
      } else {
        // ✅ Stop and export
        appScreenRecorderController.stop();
        isRecordingScreen = false;
        if (isClosed) return;
        emit(ScreenRecordingState(false));

        final path = await _exportRecording();
        if (isClosed) return;

        if (path != null) {
          emit(SmartAssistantVideoReady(path));
        } else {
          emit(SmartAssistantError("فشل تصدير التسجيل — لم يتم تسجيل أي frames"));
        }
      }
    } catch (e) {
      isRecordingScreen = false;
      if (!isClosed) emit(SmartAssistantError("خطأ في تسجيل الفيديو: $e"));
    }
  }

  // Export the recorded frames from ScreenRecorderController to a real file
  Future<String?> _exportRecording() async {
    try {
      final exporter = appScreenRecorderController.exporter;
      final frames = exporter.frames;

      debugPrint('ScreenRecorder frames count: ${frames.length}');

      if (frames.isEmpty) {
        debugPrint('No frames captured');
        return null;
      }

      final tempDir = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final gifPath = '${tempDir.path}/screen_record_$timestamp.gif';

      // Encode frames to GIF using image package
      final gifEncoder = img.GifEncoder();
      for (final frame in frames) {
        final byteData = await frame.image.toByteData(format: ImageByteFormat.rawRgba);
        if (byteData == null) continue;
        final pixels = byteData.buffer.asUint8List();
        final width = frame.image.width;
        final height = frame.image.height;
        final image = img.Image.fromBytes(
          width: width,
          height: height,
          bytes: pixels.buffer,
          order: img.ChannelOrder.rgba,
        );
        gifEncoder.addFrame(image);
      }
      final gifBytes = gifEncoder.finish();
      if (gifBytes == null || gifBytes.isEmpty) {
        debugPrint('GIF encoding failed — saving first frame as PNG fallback');
        final pngPath = '${tempDir.path}/screen_capture_$timestamp.png';
        final byteData = await frames.first.image.toByteData(format: ImageByteFormat.png);
        if (byteData != null) {
          await File(pngPath).writeAsBytes(byteData.buffer.asUint8List());
          return pngPath;
        } else {
          debugPrint('PNG fallback failed: toByteData returned null');
          return null;
        }
      }
      await File(gifPath).writeAsBytes(gifBytes);
      return gifPath;
    } catch (e) {
      debugPrint('Screen recording export error: $e');
      return null;
    }
  }

  // ── 3. Voice recording ───────────────────────────────────────────────────
  Future<void> voiceBug() async {
    if (isClosed) return;
    try {
      if (!await audioRecorder.hasPermission()) {
        if (!isClosed) emit(SmartAssistantError("لا يوجد إذن للوصول للمايك"));
        return;
      }
      if (!isRecordingAudio) {
        final tempDir = await getTemporaryDirectory();
        if (isClosed) return;
        await audioRecorder.start(
          const RecordConfig(),
          path: '${tempDir.path}/bug_audio_${DateTime.now().millisecondsSinceEpoch}.m4a',
        );
        isRecordingAudio = true;
        if (!isClosed) emit(AudioRecordingState(true));
      } else {
        final path = await audioRecorder.stop();
        isRecordingAudio = false;
        if (isClosed) return;
        emit(AudioRecordingState(false));
        if (path != null) {
          emit(SmartAssistantAudioReady(path));
        } else {
          emit(SmartAssistantError("فشل في حفظ التسجيل الصوتي"));
        }
      }
    } catch (e) {
      isRecordingAudio = false;
      if (!isClosed) emit(SmartAssistantError("خطأ في المايك: $e"));
    }
  }

  // ── 4. Talk to expert ────────────────────────────────────────────────────
  Future<void> talkToExpert() async {
    try {
      final uri = Uri.parse(
          "https://wa.me/201029187667?text=مرحباً%20أحتاج%20مساعدة%20في%20تطبيق%20الجادكو");
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (!isClosed) emit(SmartAssistantError("لا يمكن فتح واتساب"));
      }
    } catch (e) {
      if (!isClosed) emit(SmartAssistantError("خطأ: $e"));
    }
  }

  // ── 5. Upload ────────────────────────────────────────────────────────────
  Future<void> uploadScreenshot(Uint8List bytes) async {
    if (isClosed) return;
    emit(SmartAssistantLoading());
    try {
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/screenshot_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(bytes);
      if (isClosed) return;
      await _repository.uploadBugReport(file: file, type: "screenshot", extraData: deviceData.toJson());
      if (!isClosed) emit(SmartAssistantSuccess("تم رفع الصورة بنجاح ✓"));
    } catch (e) {
      if (!isClosed) emit(SmartAssistantError("فشل رفع الصورة: $e"));
    }
  }

  Future<void> uploadAudio(String path) async {
    if (isClosed) return;
    emit(SmartAssistantLoading());
    try {
      await _repository.uploadBugReport(file: File(path), type: "audio", extraData: deviceData.toJson());
      if (!isClosed) emit(SmartAssistantSuccess("تم رفع التسجيل الصوتي بنجاح ✓"));
    } catch (e) {
      if (!isClosed) emit(SmartAssistantError("فشل رفع التسجيل: $e"));
    }
  }

  Future<void> uploadVideo(String path) async {
    if (isClosed) return;
    emit(SmartAssistantLoading());
    try {
      debugPrint('Uploading video from path: $path with device data: ${deviceData.toJson()}');
      await _repository.uploadBugReport(file: File(path), type: "video", extraData: deviceData.toJson());
      if (!isClosed) emit(SmartAssistantSuccess("تم رفع الفيديو بنجاح ✓"));
    } catch (e) {
      if (!isClosed) emit(SmartAssistantError("فشل رفع الفيديو: $e"));
    }
  }

  // ── Device info ───────────────────────────────────────────────────────────
  DeviceDiagnosticsModel deviceData = DeviceDiagnosticsModel(
    platform: '', deviceName: '', osVersion: '',
    screenResolution: '', appVersion: '', batteryState: '', networkLatency: '',
  );

  Future<void> initDeviceInfo(BuildContext context) async {
    if (isClosed) return;
    emit(SmartAssistantLoading());
    try {
      deviceData = await getDeviceInfo(context);
      if (!isClosed) emit(SmartAssistantDeviceInfoState(deviceData));
    } catch (e) {
      if (!isClosed) emit(SmartAssistantError("فشل جلب معلومات الجهاز: $e"));
    }
  }

  Future<DeviceDiagnosticsModel> getDeviceInfo(BuildContext context) async {
    String batteryState = 'Unknown';
    String networkLatency = 'Unknown';
    String screenResolution = '';
    final String appVersion = Utils.versionApp;
    String? browser;
    final String? lastApiError = DioService().lastApiError;

    try {
      final flutterView = View.of(context);
      screenResolution =
      '${flutterView.display.size.width.toInt()} x ${flutterView.display.size.height.toInt()}';

      if (kIsWeb) {
        final WebBrowserInfo webInfo = await deviceInfo.webBrowserInfo;
        browser = webInfo.browserName.name;
        return DeviceDiagnosticsModel(
          platform: 'Web', deviceName: webInfo.browserName.name,
          osVersion: webInfo.userAgent ?? 'Unknown', browser: browser,
          screenResolution: screenResolution, appVersion: appVersion,
          lastApiError: lastApiError, batteryState: batteryState, networkLatency: networkLatency,
        );
      } else if (Platform.isAndroid) {
        final AndroidDeviceInfo info = await deviceInfo.androidInfo;
        batteryState = await _getBatteryLevel();
        networkLatency = await _getNetworkLatency();
        return DeviceDiagnosticsModel(
          platform: 'Android', deviceName: '${info.manufacturer} ${info.model}',
          osVersion: info.version.release, screenResolution: screenResolution,
          appVersion: appVersion, lastApiError: lastApiError,
          batteryState: batteryState, networkLatency: networkLatency,
        );
      } else if (Platform.isIOS) {
        final IosDeviceInfo info = await deviceInfo.iosInfo;
        batteryState = await _getBatteryLevel();
        networkLatency = await _getNetworkLatency();
        return DeviceDiagnosticsModel(
          platform: 'iOS', deviceName: info.utsname.machine,
          osVersion: info.systemVersion, screenResolution: screenResolution,
          appVersion: appVersion, lastApiError: lastApiError,
          batteryState: batteryState, networkLatency: networkLatency,
        );
      } else if (Platform.isWindows) {
        final WindowsDeviceInfo info = await deviceInfo.windowsInfo;
        batteryState = await _getBatteryLevel();
        networkLatency = await _getNetworkLatency();
        return DeviceDiagnosticsModel(
          platform: 'Windows', deviceName: info.computerName,
          osVersion: 'Windows ${info.releaseId}', screenResolution: screenResolution,
          appVersion: appVersion, lastApiError: lastApiError,
          batteryState: batteryState, networkLatency: networkLatency,
        );
      } else if (Platform.isMacOS) {
        final MacOsDeviceInfo info = await deviceInfo.macOsInfo;
        batteryState = await _getBatteryLevel();
        networkLatency = await _getNetworkLatency();
        return DeviceDiagnosticsModel(
          platform: 'macOS', deviceName: info.model,
          osVersion: info.osRelease, screenResolution: screenResolution,
          appVersion: appVersion, lastApiError: lastApiError,
          batteryState: batteryState, networkLatency: networkLatency,
        );
      }
    } catch (e) {
      return DeviceDiagnosticsModel(
        platform: 'Error', deviceName: '', osVersion: 'Could not detect',
        screenResolution: screenResolution, appVersion: appVersion,
        lastApiError: e.toString(), batteryState: batteryState, networkLatency: networkLatency,
      );
    }

    return DeviceDiagnosticsModel(
      platform: Platform.operatingSystem, deviceName: '',
      osVersion: Platform.operatingSystemVersion, screenResolution: screenResolution,
      appVersion: appVersion, lastApiError: lastApiError,
      batteryState: batteryState, networkLatency: networkLatency,
    );
  }

  Future<String> _getBatteryLevel() async {
    try { return '${await Battery().batteryLevel}%'; } catch (_) { return 'غير متوفر'; }
  }

  Future<String> _getNetworkLatency() async {
    try {
      final sw = Stopwatch()..start();
      final result = await InternetAddress.lookup('google.com');
      sw.stop();
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty
          ? '${sw.elapsedMilliseconds}ms'
          : 'غير متصل';
    } catch (_) { return 'غير متصل'; }
  }

  List<ApiRequestLog> getRecentApiLogs() => DioService().recentRequests;

  @override
  Future<void> close() async {
    await audioRecorder.dispose();
    super.close();
  }
}