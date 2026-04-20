import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:url_launcher/url_launcher.dart';

import '../../utils/utils.dart';

import 'update_repository.dart';

part 'update_state.dart';

class UpdateCubit extends Cubit<UpdateState> {
  final UpdateRepository _repository = UpdateRepository();

  UpdateCubit() : super(const UpdateInitial());

  bool _checkInProgress = false;

  int _compareVersions(String first, String second) {
    debugPrint('🔍 [UpdateCubit] Comparing versions: "$first" vs "$second"');
    final firstParts = first.split('.').map((part) => int.tryParse(part) ?? 0).toList();
    debugPrint('🔍 [UpdateCubit] Parsed first version parts: $firstParts');
    final secondParts = second.split('.').map((part) => int.tryParse(part) ?? 0).toList();
    debugPrint('🔍 [UpdateCubit] Parsed second version parts: $secondParts');
    final maxLength = firstParts.length > secondParts.length ? firstParts.length : secondParts.length;
    debugPrint('🔍 [UpdateCubit] Max version parts length: $maxLength');

    for (int index = 0; index < maxLength; index++) {
      final firstValue = index < firstParts.length ? firstParts[index] : 0;
      final secondValue = index < secondParts.length ? secondParts[index] : 0;

      if (firstValue != secondValue) {
        debugPrint('🔍 [UpdateCubit] Version difference found at index $index: $firstValue vs $secondValue');
        return firstValue.compareTo(secondValue);
      }
    }
    debugPrint('🔍 [UpdateCubit] Versions are equal');
    return 0;
  }

  /// Main centralized method to check app update rules from the server.
  /// MustUpdateVersion is mapped to Utils.ifGoogleOrIOSRelease directly.
  Future<void> checkAppUpdate({
    required String currentVersion,
    required String code,
  }) async {
    // Skip if already checking
    if (_checkInProgress) {
      debugPrint('⏭️ [UpdateCubit] Update check already in progress');
      return;
    }

    // Skip on desktop platforms
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      debugPrint('ℹ️ [UpdateCubit] Desktop platform detected, skipping update check');
      emit(const UpdateSkippedDesktop());
      return;
    }

    _checkInProgress = true;
    emit(const UpdateChecking());

    try {
      // Fetch remote version and mandatory flag from API.
      final serverData = await _repository.fetchRemoteVersion(code);
      final remoteVersion = serverData['AppVersion'] as String;
      final isMandatoryUpdate = serverData['MustUpdateVersion'] == true;
      final apiApkUrl = (serverData['ApkUrl'] as String?)?.trim();
      final apkUrl = (apiApkUrl != null && apiApkUrl.isNotEmpty)
          ? apiApkUrl
          : Utils.directApkUrl;

      // Keep this mapped exactly to server MustUpdateVersion.
      Utils.ifGoogleOrIOSRelease =isMandatoryUpdate;

      debugPrint('📊 [UpdateCubit] Comparison:');
      debugPrint('   Current: $currentVersion');
      debugPrint('   Remote: $remoteVersion');
      debugPrint('   Mandatory: $isMandatoryUpdate');
      debugPrint('   APK URL: $apkUrl');

      // ✅ NEW LOGIC:
      // If MustUpdateVersion = false → NO dialog, NO check at all
      // If MustUpdateVersion = true → Compare versions:
      //   - Remote > Current → Show "Update Available" dialog
      //   - Remote == Current → Show "Already on latest" dialog
      //   - Remote < Current → NO dialog (shouldn't happen)

      if (!isMandatoryUpdate) {
        // Server says no mandatory update needed → skip all checks
        debugPrint('ℹ️ [UpdateCubit] MustUpdateVersion=false, skipping update dialog');
        emit(const UpdateUpToDate());
        return;
      }

      // MustUpdateVersion = true → Compare versions
      final currentVersionNumber = currentVersion.split('V').last;
      debugPrint('🔍 [UpdateCubit] Extracted version number: $currentVersionNumber');
      final versionComparison = _compareVersions(remoteVersion, currentVersionNumber);
      debugPrint('🔍 [UpdateCubit] Version comparison: ${versionComparison > 0 ? 'Remote is newer' : versionComparison < 0 ? 'Remote is older' : 'Versions are equal'}');

      if (versionComparison > 0) {
        // Remote version is newer → Show mandatory update dialog
        emit(UpdateAvailable(
          newVersion: remoteVersion,
          isMandatory: true,
          apkUrl: apkUrl,
        ));
        debugPrint('✅ [UpdateCubit] Update available - Remote version is newer');
      } else if (versionComparison == 0) {
        // Versions are equal → Show "Already on latest" message
        debugPrint('ℹ️ [UpdateCubit] Already on latest version ($remoteVersion)');
        emit(const UpdateUpToDate());
      } else {
        emit(UpdateAvailable(
          newVersion: remoteVersion,
          isMandatory: true,
          apkUrl: apkUrl,
        ));
        debugPrint('✅ [UpdateCubit] Update available - Remote version is newer');

      }
    } catch (e, stackTrace) {
      debugPrint('❌ [UpdateCubit] Error checking for update: $e');
      debugPrint('📍 StackTrace: $stackTrace');
      emit(UpdateError('Failed to check updates: $e'));
    } finally {
      _checkInProgress = false;
    }
  }

  Future<void> openUpdateLink(String url) async {
    try {
      final uri = Uri.parse(url);
      final didLaunch = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!didLaunch) {
        emit(const UpdateError('Could not open update link.'));
      }
    } catch (e, stackTrace) {
      debugPrint('❌ [UpdateCubit] Error launching update link: $e');
      debugPrint('📍 StackTrace: $stackTrace');
      emit(UpdateError('Could not open update link: $e'));
    }
  }

  /// Get current update state for UI binding
  UpdateState getCurrentState() => state;

  /// Check if update is mandatory
  bool isMandatoryUpdate() => state is UpdateAvailable &&
      (state as UpdateAvailable).isMandatory;
}