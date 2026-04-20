import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../models/device_info_model.dart';

@immutable
sealed class SmartAssistantState {}

class SmartAssistantIniteState extends SmartAssistantState {}

class SmartAssistantLoading extends SmartAssistantState {}

class SmartAssistantSuccess extends SmartAssistantState {
  final String message;
  SmartAssistantSuccess(this.message);
}

class SmartAssistantError extends SmartAssistantState {
  final String error;
  SmartAssistantError(this.error);
}

// ── Recording states ──────────────────────────────────────────────────────────

class ScreenRecordingState extends SmartAssistantState {
  final bool isRecording;
  ScreenRecordingState(this.isRecording);
}

class AudioRecordingState extends SmartAssistantState {
  final bool isRecording;
  AudioRecordingState(this.isRecording);
}

// ── "Ready for preview" states — emitted when capture/recording is done ───────
// Widget listens for these → closes drawer → navigates to PreviewScreen

class SmartAssistantScreenshotReady extends SmartAssistantState {
  final Uint8List imageBytes;
  SmartAssistantScreenshotReady(this.imageBytes);
}

class SmartAssistantAudioReady extends SmartAssistantState {
  final String path;
  SmartAssistantAudioReady(this.path);
}

class SmartAssistantVideoReady extends SmartAssistantState {
  final String path;
  SmartAssistantVideoReady(this.path);
}

// ── Upload states ─────────────────────────────────────────────────────────────

class SmartAssistantUploadingState extends SmartAssistantState {
  final double progress;
  SmartAssistantUploadingState(this.progress);
}

// ── Device info state ─────────────────────────────────────────────────────────

class SmartAssistantDeviceInfoState extends SmartAssistantState {
  final DeviceDiagnosticsModel deviceInfo;
  SmartAssistantDeviceInfoState(this.deviceInfo);
}