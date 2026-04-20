import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/network/remote/dio_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player/video_player.dart';
import '../../../../../../core/local_service/key_string.dart';
import 'cubit/smart_assistant_cubit.dart';
import 'cubit/smart_assistant_state.dart';

// Packages needed in pubspec.yaml:
//   video_player: ^2.9.1   ← for audio preview (.m4a)
//   image: ^4.2.0          ← already used in cubit for GIF encoding

bool _isEn(BuildContext context) =>
    AppLocalizations.of(context)!.locale == const Locale('en');

// ─────────────────────────────────────────────────────────────────────────────
// OPEN FUNCTION
// ─────────────────────────────────────────────────────────────────────────────
void openSmartAssistant(BuildContext context) {
  final navContext = navigatorKey.currentContext;
  if (navContext == null) return;

  final isEn = _isEn(context);
  final cubit = SmartAssistantCubit()..initDeviceInfo(context);

  StreamSubscription<SmartAssistantState>? sub;
  sub = cubit.stream.listen((state) {
    if (state is SmartAssistantScreenshotReady) {
      sub?.cancel();
      _openPreview(navContext,
          type: _PreviewType.screenshot, screenshotBytes: state.imageBytes,
          cubit: cubit, onDone: () { if (!cubit.isClosed) cubit.close(); });
    } else if (state is SmartAssistantAudioReady) {
      sub?.cancel();
      _openPreview(navContext,
          type: _PreviewType.audio, audioPath: state.path,
          cubit: cubit, onDone: () { if (!cubit.isClosed) cubit.close(); });
    } else if (state is SmartAssistantVideoReady) {
      sub?.cancel();
      _openPreview(navContext,
          type: _PreviewType.gif, gifPath: state.path,
          cubit: cubit, onDone: () { if (!cubit.isClosed) cubit.close(); });
    }
  });

  showGeneralDialog(
    context: navContext,
    barrierDismissible: true,
    barrierLabel: "SmartAssistant",
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (ctx, anim1, anim2) {
      return Align(
        alignment: isEn ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          width: MediaQuery.of(ctx).size.width * 0.85,
          height: double.infinity,
          color: Colors.white,
          child: BlocProvider.value(value: cubit, child: const SmartAssistantWidget()),
        ),
      );
    },
    transitionBuilder: (ctx, anim1, anim2, child) {
      final begin = isEn ? const Offset(1, 0) : const Offset(-1, 0);
      return SlideTransition(
        position: Tween<Offset>(begin: begin, end: Offset.zero)
            .animate(CurvedAnimation(parent: anim1, curve: Curves.easeOutCubic)),
        child: child,
      );
    },
  ).then((_) {
    if (!cubit.isActionInProgress && !cubit.isClosed) {
      sub?.cancel();
      cubit.close();
    }
  });
}

// ─────────────────────────────────────────────────────────────────────────────
// FLOATING STOP OVERLAY
// ─────────────────────────────────────────────────────────────────────────────
OverlayEntry? _recordingOverlay;

void _showRecordingOverlay({required SmartAssistantCubit cubit, required bool isAudio}) {
  _removeRecordingOverlay();
  final overlay = Overlay.of(navigatorKey.currentContext!);
  late OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _FloatingStopButton(
      isAudio: isAudio, cubit: cubit,
      onStop: () {
        _removeRecordingOverlay();
        if (isAudio) cubit.voiceBug(); else cubit.record();
      },
    ),
  );
  _recordingOverlay = entry;
  overlay.insert(entry);
}

void _removeRecordingOverlay() {
  _recordingOverlay?.remove();
  _recordingOverlay = null;
}

// ─────────────────────────────────────────────────────────────────────────────
// FLOATING STOP BUTTON
// ─────────────────────────────────────────────────────────────────────────────
class _FloatingStopButton extends StatefulWidget {
  final bool isAudio;
  final SmartAssistantCubit cubit;
  final VoidCallback onStop;
  const _FloatingStopButton({required this.isAudio, required this.cubit, required this.onStop});

  @override
  State<_FloatingStopButton> createState() => _FloatingStopButtonState();
}

class _FloatingStopButtonState extends State<_FloatingStopButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulse;
  Offset _position = const Offset(20, 120);
  int _seconds = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
      ..repeat(reverse: true);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) { if (mounted) setState(() => _seconds++); });
  }

  @override
  void dispose() { _pulse.dispose(); _timer?.cancel(); super.dispose(); }

  String get _timeLabel =>
      '${(_seconds ~/ 60).toString().padLeft(2, '0')}:${(_seconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final color = widget.isAudio ? Colors.orange : Colors.red;
    final icon = widget.isAudio ? Icons.mic : Icons.videocam;
    return Positioned(
      left: _position.dx, top: _position.dy,
      child: GestureDetector(
        onPanUpdate: (d) => setState(() => _position += d.delta),
        child: Material(
          color: Colors.transparent,
          child: AnimatedBuilder(
            animation: _pulse,
            builder: (_, __) => Container(
              decoration: BoxDecoration(
                color: Colors.black87, borderRadius: BorderRadius.circular(40),
                boxShadow: [BoxShadow(color: color.withOpacity(0.3 + _pulse.value * 0.3), blurRadius: 16 + _pulse.value * 8, spreadRadius: 2)],
                border: Border.all(color: color.withOpacity(0.6 + _pulse.value * 0.4), width: 1.5),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Container(width: 10, height: 10,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: color.withOpacity(0.6 + _pulse.value * 0.4))),
                const SizedBox(width: 8),
                Icon(icon, color: color, size: 18),
                const SizedBox(width: 6),
                Text(_timeLabel, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: widget.onStop,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(8), border: Border.all(color: color.withOpacity(0.5))),
                    child: Icon(Icons.stop_rounded, color: color, size: 18),
                  ),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// WIDGET & BODY
// ─────────────────────────────────────────────────────────────────────────────
class SmartAssistantWidget extends StatelessWidget {
  const SmartAssistantWidget({super.key});
  @override
  Widget build(BuildContext context) => const _SmartAssistantBody();
}

class _SmartAssistantBody extends StatelessWidget {
  const _SmartAssistantBody();

  void _closeAndRun(BuildContext context, Future<void> Function() action) {
    final cubit = context.read<SmartAssistantCubit>();
    final navigator = Navigator.of(context, rootNavigator: true);
    cubit.isActionInProgress = true;
    navigator.pop();
    Future.delayed(const Duration(milliseconds: 400), () async {
      if (!cubit.isClosed) await action();
      cubit.isActionInProgress = false;
    });
  }

  void _startRecording({required BuildContext context, required bool isAudio}) {
    final cubit = context.read<SmartAssistantCubit>();
    final navigator = Navigator.of(context, rootNavigator: true);
    cubit.isActionInProgress = true;
    navigator.pop();
    Future.delayed(const Duration(milliseconds: 400), () async {
      if (cubit.isClosed) return;
      if (isAudio) await cubit.voiceBug(); else await cubit.record();
      _showRecordingOverlay(cubit: cubit, isAudio: isAudio);
      cubit.isActionInProgress = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cubit = context.read<SmartAssistantCubit>();

    return Directionality(
      textDirection: _isEn(context) ? TextDirection.ltr : TextDirection.rtl,
      child: BlocConsumer<SmartAssistantCubit, SmartAssistantState>(
        listener: (context, state) {
          if (state is ScreenRecordingState && !state.isRecording) _removeRecordingOverlay();
          if (state is AudioRecordingState && !state.isRecording) _removeRecordingOverlay();
          if (state is SmartAssistantError) {
            _removeRecordingOverlay();
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(state.error), backgroundColor: Colors.red, behavior: SnackBarBehavior.floating));
          }
        },
        builder: (context, state) {
          final isLoadingDeviceInfo = state is SmartAssistantLoading && cubit.deviceData.platform.isEmpty;
          final isRecordingScreen = state is ScreenRecordingState && state.isRecording;
          final isRecordingAudio = state is AudioRecordingState && state.isRecording;
          final recentLogs = DioService().recentRequests;

          return Material(
            color: Colors.white,
            child: SafeArea(
              child: Column(children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Row(children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: AppColors.mainColor.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                      child: Icon(Icons.auto_fix_high, color: AppColors.mainColor, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(l.translate(keyString.smartAssistantTitle),
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.selectedColor)),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.6,
                        child: Text(l.translate(keyString.smartAssistantSubtitle),
                            maxLines: 3, overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 11, color: Colors.grey)),
                      ),
                    ]),
                  ]),
                ),
                const Divider(height: 24),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      _buildSectionTitle(l.translate(keyString.supportActions)),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                        _buildActionBtn(Icons.videocam_outlined, l.translate(keyString.record),
                            isActive: isRecordingScreen, activeColor: Colors.red,
                            onTap: () => _startRecording(context: context, isAudio: false)),
                        _buildActionBtn(Icons.fullscreen_exit_outlined, l.translate(keyString.shot),
                            onTap: () => _closeAndRun(context, cubit.shot)),
                        _buildActionBtn(Icons.mic_none_outlined, l.translate(keyString.voiceBug),
                            isActive: isRecordingAudio, activeColor: Colors.orange,
                            onTap: () => _startRecording(context: context, isAudio: true)),
                      ]),
                      const SizedBox(height: 24),
                      _buildSectionTitle(l.translate(keyString.autoDiag)),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(color: Colors.blueGrey[50]?.withOpacity(0.4), borderRadius: BorderRadius.circular(14)),
                        child: isLoadingDeviceInfo
                            ? const Center(child: Padding(padding: EdgeInsets.all(16), child: CircularProgressIndicator()))
                            : Column(children: [
                          _buildDiagRow(l.translate(keyString.device), cubit.deviceData.deviceName.isNotEmpty ? cubit.deviceData.deviceName : "—", isBold: true),
                          _buildDiagRow(l.translate(keyString.platform), cubit.deviceData.platform.isNotEmpty ? cubit.deviceData.platform : "—"),
                          _buildDiagRow(l.translate(keyString.osVersion), cubit.deviceData.osVersion.isNotEmpty ? cubit.deviceData.osVersion : "—"),
                          if (cubit.deviceData.browser != null) _buildDiagRow(l.translate(keyString.browser), cubit.deviceData.browser!),
                          _buildDiagRow(l.translate(keyString.screenRes), cubit.deviceData.screenResolution.isNotEmpty ? cubit.deviceData.screenResolution : "—"),
                          _buildDiagRow(l.translate(keyString.battery), cubit.deviceData.batteryState, valueColor: _batteryColor(cubit.deviceData.batteryState)),
                          _buildDiagRow(l.translate(keyString.latency), cubit.deviceData.networkLatency, valueColor: _latencyColor(cubit.deviceData.networkLatency)),
                          _buildDiagRow(l.translate(keyString.your_version), cubit.deviceData.appVersion, valueColor: AppColors.mainColor),
                          if (cubit.deviceData.lastApiError != null) _buildDiagRow(l.translate(keyString.lastApiError), cubit.deviceData.lastApiError!, valueColor: Colors.red),
                        ]),
                      ),
                      const SizedBox(height: 20),
                      _buildSectionTitle(l.translate(keyString.recentApi)),
                      if (recentLogs.isEmpty)
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(14)),
                          child: Center(child: Text(l.translate(keyString.noRequests), style: const TextStyle(color: Colors.grey, fontSize: 13))),
                        )
                      else
                        ...recentLogs.reversed.map((log) => _buildApiLogCard(log)),
                      const SizedBox(height: 24),
                    ]),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: ElevatedButton.icon(
                    onPressed: () => cubit.talkToExpert(),
                    icon: const Icon(Icons.headset_mic_outlined, color: Colors.white),
                    label: Text(l.translate(keyString.talkExpert), style: const TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0D1B2A),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PREVIEW
// ─────────────────────────────────────────────────────────────────────────────
// ✅ gif type added — screen recording exports as GIF not video
enum _PreviewType { screenshot, audio, gif }

void _openPreview(BuildContext context, {
  required _PreviewType type, required SmartAssistantCubit cubit,
  required VoidCallback onDone, Uint8List? screenshotBytes,
  String? audioPath, String? gifPath,
}) {
  Navigator.of(context, rootNavigator: true).push(MaterialPageRoute(
    builder: (_) => BlocProvider.value(
      value: cubit,
      child: _PreviewScreen(type: type, screenshotBytes: screenshotBytes, audioPath: audioPath, gifPath: gifPath),
    ),
  )).then((_) => onDone());
}

class _PreviewScreen extends StatelessWidget {
  final _PreviewType type;
  final Uint8List? screenshotBytes;
  final String? audioPath;
  final String? gifPath;

  const _PreviewScreen({required this.type, this.screenshotBytes, this.audioPath, this.gifPath});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cubit = context.read<SmartAssistantCubit>();

    return Directionality(
      textDirection: _isEn(context) ? TextDirection.ltr : TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF0D1B2A),
        appBar: AppBar(
          backgroundColor: const Color(0xFF0D1B2A), elevation: 0,
          leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white), onPressed: () => Navigator.of(context).pop()),
          title: Text(l.translate(keyString.previewTitle), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
        body: BlocConsumer<SmartAssistantCubit, SmartAssistantState>(
          listener: (context, state) {
            if (state is SmartAssistantSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.green, behavior: SnackBarBehavior.floating));
              Navigator.of(context).pop();
            }
            if (state is SmartAssistantError) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error), backgroundColor: Colors.red, behavior: SnackBarBehavior.floating));
            }
          },
          builder: (context, state) {
            final isSending = state is SmartAssistantUploadingState || state is SmartAssistantLoading;
            return Column(children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
                  ),
                  child: ClipRRect(borderRadius: BorderRadius.circular(20), child: _buildContent(context, l)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                child: Column(children: [
                  SizedBox(
                    width: double.infinity, height: 52,
                    child: ElevatedButton.icon(
                      onPressed: isSending ? null : () => _send(cubit),
                      icon: isSending ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Icon(Icons.cloud_upload_outlined, color: Colors.white),
                      label: Text(isSending ? l.translate(keyString.sending) : l.translate(keyString.sendToServer), style: const TextStyle(color: Colors.white, fontSize: 15)),
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.mainColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity, height: 52,
                    child: OutlinedButton.icon(
                      onPressed: isSending ? null : () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      label: Text(l.translate(keyString.discard), style: const TextStyle(color: Colors.redAccent, fontSize: 15)),
                      style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.redAccent, width: 1.2), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                    ),
                  ),
                ]),
              ),
            ]);
          },
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, AppLocalizations l) {
    switch (type) {
      case _PreviewType.screenshot:
        if (screenshotBytes == null) return _emptyState(l.translate(keyString.screenshotPreview));
        return Stack(fit: StackFit.expand, children: [
          Image.memory(screenshotBytes!, fit: BoxFit.contain),
          Positioned(top: 12, left: 12, child: _badge(Icons.image_outlined, l.translate(keyString.screenshotPreview), Colors.blue)),
        ]);
      case _PreviewType.audio:
        return audioPath != null ? _AudioPlayerWidget(path: audioPath!) : _emptyState(l.translate(keyString.audioPreview));
    // ✅ GIF preview — Flutter's Image.file handles GIF animation natively
      case _PreviewType.gif:
        return gifPath != null ? _GifPreviewWidget(path: gifPath!) : _emptyState(l.translate(keyString.videoPreview));
    }
  }

  void _send(SmartAssistantCubit cubit) {
    switch (type) {
      case _PreviewType.screenshot: cubit.uploadScreenshot(screenshotBytes!); break;
      case _PreviewType.audio: cubit.uploadAudio(audioPath!); break;
      case _PreviewType.gif: cubit.uploadVideo(gifPath!); break;
    }
  }

  Widget _emptyState(String label) => Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
    const Icon(Icons.broken_image_outlined, color: Colors.white30, size: 64),
    const SizedBox(height: 12),
    Text(label, style: const TextStyle(color: Colors.white30, fontSize: 14)),
  ]));

  Widget _badge(IconData icon, String label, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, color: color, size: 14), const SizedBox(width: 5),
      Text(label, style: TextStyle(color: color, fontSize: 12)),
    ]),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// ✅ GIF PREVIEW
// Flutter's Image.file with gaplessPlayback handles animated GIFs natively.
// No package needed — Flutter handles GIF out of the box.
// ─────────────────────────────────────────────────────────────────────────────
class _GifPreviewWidget extends StatefulWidget {
  final String path;
  const _GifPreviewWidget({required this.path});

  @override
  State<_GifPreviewWidget> createState() => _GifPreviewWidgetState();
}

class _GifPreviewWidgetState extends State<_GifPreviewWidget> {
  bool _fileExists = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _checkFile();
  }

  Future<void> _checkFile() async {
    final exists = await File(widget.path).exists();
    if (mounted) setState(() { _fileExists = exists; _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator(color: Colors.red));
    if (!_fileExists) {
      return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.broken_image_outlined, color: Colors.white30, size: 64),
        const SizedBox(height: 12),
        Text(widget.path.split('/').last, style: const TextStyle(color: Colors.white30, fontSize: 11)),
      ]));
    }

    return Stack(fit: StackFit.expand, children: [
      // ✅ Flutter natively animates GIF files loaded via Image.file
      Image.file(
        File(widget.path),
        fit: BoxFit.contain,
        gaplessPlayback: true,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
          if (wasSynchronouslyLoaded || frame != null) return child;
          return const Center(child: CircularProgressIndicator(color: Colors.red));
        },
      ),
      // Badge
      Positioned(
        top: 12, left: 12,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
          child: const Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.gif_box_outlined, color: Colors.red, size: 16),
            SizedBox(width: 5),
            Text('Screen Recording', style: TextStyle(color: Colors.red, fontSize: 12)),
          ]),
        ),
      ),
    ]);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ✅ AUDIO PLAYER — uses video_player for .m4a files
// ─────────────────────────────────────────────────────────────────────────────
class _AudioPlayerWidget extends StatefulWidget {
  final String path;
  const _AudioPlayerWidget({required this.path});

  @override
  State<_AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<_AudioPlayerWidget>
    with SingleTickerProviderStateMixin {
  late VideoPlayerController _controller;
  late AnimationController _wave;
  bool _isInitialized = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _wave = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..repeat(reverse: true);
    _initController();
  }

  Future<void> _initController() async {
    try {
      _controller = VideoPlayerController.file(File(widget.path));
      await _controller.initialize();
      _controller.addListener(() { if (mounted) setState(() {}); });
      if (mounted) setState(() => _isInitialized = true);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    }
  }

  @override
  void dispose() { _controller.dispose(); _wave.dispose(); super.dispose(); }

  String _fmt(Duration d) =>
      '${d.inMinutes.remainder(60).toString().padLeft(2, '0')}:${d.inSeconds.remainder(60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    if (_error != null) return _errorWidget(_error!);
    if (!_isInitialized) return const Center(child: CircularProgressIndicator(color: Colors.orange));

    final position = _controller.value.position;
    final duration = _controller.value.duration;
    final isPlaying = _controller.value.isPlaying;
    final progress = duration.inMilliseconds > 0
        ? (position.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0)
        : 0.0;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 90, height: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.orange.withOpacity(0.1),
              border: Border.all(color: Colors.orange.withOpacity(isPlaying ? 0.8 : 0.3), width: 2),
            ),
            child: Icon(isPlaying ? Icons.graphic_eq_rounded : Icons.mic, color: Colors.orange, size: 44),
          ),
          const SizedBox(height: 20),
          AnimatedBuilder(
            animation: _wave,
            builder: (_, __) => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(18, (i) {
                final factor = i % 3 == 0 ? _wave.value : i % 3 == 1 ? 1 - _wave.value : 0.5;
                final h = isPlaying ? 6.0 + (18.0 * factor) : 6.0;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2), width: 4, height: h,
                  decoration: BoxDecoration(color: Colors.orange.withOpacity(isPlaying ? 0.85 : 0.3), borderRadius: BorderRadius.circular(2)),
                );
              }),
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () => isPlaying ? _controller.pause() : _controller.play(),
            child: Container(
              width: 68, height: 68,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.orange.withOpacity(0.15), border: Border.all(color: Colors.orange, width: 2)),
              child: Icon(isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded, color: Colors.orange, size: 38),
            ),
          ),
          const SizedBox(height: 16),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: Colors.orange, inactiveTrackColor: Colors.orange.withOpacity(0.2),
              thumbColor: Colors.orange, trackHeight: 3,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
              overlayShape: SliderComponentShape.noOverlay,
            ),
            child: Slider(
              value: progress,
              onChanged: (v) => _controller.seekTo(Duration(milliseconds: (v * duration.inMilliseconds).round())),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(_fmt(position), style: const TextStyle(color: Colors.orange, fontSize: 12, fontWeight: FontWeight.bold)),
              Text(_fmt(duration), style: const TextStyle(color: Colors.white54, fontSize: 12)),
            ]),
          ),
        ]),
      ),
    );
  }
}

Widget _errorWidget(String message) => Center(
  child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
    const Icon(Icons.error_outline, color: Colors.red, size: 48),
    const SizedBox(height: 12),
    Text(message, style: const TextStyle(color: Colors.red, fontSize: 12), textAlign: TextAlign.center),
  ])),
);

// ─────────────────────────────────────────────────────────────────────────────
// SHARED HELPERS
// ─────────────────────────────────────────────────────────────────────────────
Widget _buildSectionTitle(String title) => Padding(
  padding: const EdgeInsets.only(bottom: 10),
  child: Text(title, style: const TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
);

Widget _buildActionBtn(IconData icon, String label, {VoidCallback? onTap, bool isActive = false, Color activeColor = Colors.red}) =>
    GestureDetector(
      onTap: onTap,
      child: Column(children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: isActive ? activeColor.withOpacity(0.12) : Colors.blueGrey[50],
            borderRadius: BorderRadius.circular(13),
            border: isActive ? Border.all(color: activeColor, width: 1.5) : null,
          ),
          child: Icon(icon, color: isActive ? activeColor : Colors.blueGrey, size: 22),
        ),
        const SizedBox(height: 5),
        Text(label, style: TextStyle(fontSize: 11, color: isActive ? activeColor : Colors.blueGrey, fontWeight: isActive ? FontWeight.bold : FontWeight.normal)),
      ]),
    );

Widget _buildDiagRow(String label, String value, {bool isBold = false, Color? valueColor}) =>
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
        Flexible(child: Text(value, textAlign: TextAlign.end, maxLines: 1, overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13, fontWeight: isBold ? FontWeight.bold : FontWeight.normal, color: valueColor ?? Colors.black87))),
      ]),
    );

Widget _buildApiLogCard(ApiRequestLog log) {
  final bool isError = log.errorMessage != null || (log.statusCode != null && log.statusCode! >= 400);
  final Color c = isError ? Colors.red : Colors.green;
  return Container(
    margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: c.withOpacity(0.05), borderRadius: BorderRadius.circular(12), border: Border.all(color: c.withOpacity(0.2))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        _methodBadge(log.method), const SizedBox(width: 8),
        Expanded(child: Text(_shortenUrl(log.url), style: const TextStyle(fontSize: 12, color: Colors.black87), maxLines: 1, overflow: TextOverflow.ellipsis)),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(color: c.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
          child: Text(log.statusCode?.toString() ?? 'ERR', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: c)),
        ),
      ]),
      if (log.errorMessage != null) ...[
        const SizedBox(height: 6),
        Row(children: [
          const Icon(Icons.error_outline, color: Colors.red, size: 13), const SizedBox(width: 4),
          Expanded(child: Text(log.errorMessage!, style: const TextStyle(color: Colors.red, fontSize: 11), maxLines: 2, overflow: TextOverflow.ellipsis)),
        ]),
      ],
      const SizedBox(height: 4),
      Text(_formatTime(log.timestamp), style: const TextStyle(color: Colors.grey, fontSize: 10)),
    ]),
  );
}

Widget _methodBadge(String method) {
  const Map<String, Color> colors = {'GET': Colors.blue, 'POST': Colors.green, 'PUT': Colors.orange, 'DELETE': Colors.red, 'PATCH': Colors.purple};
  final color = colors[method.toUpperCase()] ?? Colors.grey;
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
    decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(5)),
    child: Text(method.toUpperCase(), style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: color)),
  );
}

Color _batteryColor(String v) { final n = int.tryParse(v.replaceAll('%', '')) ?? 100; if (n <= 20) return Colors.red; if (n <= 50) return Colors.orange; return Colors.green; }
Color _latencyColor(String v) { final n = int.tryParse(v.replaceAll('ms', '')) ?? 0; if (n == 0) return Colors.red; if (n > 300) return Colors.orange; return Colors.green; }
String _shortenUrl(String url) { try { final uri = Uri.parse(url); return uri.path + (uri.query.isNotEmpty ? '?...' : ''); } catch (_) { return url; } }
String _formatTime(DateTime dt) => '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}:${dt.second.toString().padLeft(2, '0')}';
