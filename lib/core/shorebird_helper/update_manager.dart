import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../utils/utils.dart';
import '../widgets/update_alert.dart';
import 'cubit/update_cubit.dart';

class UpdateManager {
  const UpdateManager();

  Future<void> checkForUpdates(BuildContext context) async {
    if (!context.mounted) return;
    if (Utils.code.trim().isEmpty) return;

    debugPrint('🔄 [UpdateManager] Starting update check...');

    // Trigger the check
    await context.read<UpdateCubit>().checkAppUpdate(
      currentVersion: Utils.versionApp,
      code: Utils.code,
    );

    // Wait a moment for state to be updated, then check and show dialog
    if (!context.mounted) return;
    
    // Use addPostFrameCallback to ensure context is ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) return;
      
      try {
        final updateCubit = context.read<UpdateCubit>();
        final currentState = updateCubit.getCurrentState();
        
        debugPrint('📊 [UpdateManager] Current state: ${currentState.runtimeType}');
        debugPrint('   ifGoogleOrIOSRelease: ${Utils.ifGoogleOrIOSRelease}');
        debugPrint('   allowToUpdate: ${Utils.allowToUpdate}');
        
        // Show dialog if update is available AND user allows updates AND server requires mandatory update
        if (currentState is UpdateAvailable) {
          debugPrint('✅ [UpdateManager] Update Available detected');
          debugPrint('   isMandatory: ${currentState.isMandatory}');
          
          if (Utils.ifGoogleOrIOSRelease && Utils.allowToUpdate) {
            debugPrint('✅ [UpdateManager] Showing update dialog...');
            _showUpdateDialog(
              context,
              version: currentState.newVersion,
              isMandatory: currentState.isMandatory,
              apkUrl: currentState.apkUrl,
            );
          } else {
            debugPrint('⏭️ [UpdateManager] Dialog conditions not met:');
            debugPrint('   ifGoogleOrIOSRelease=${Utils.ifGoogleOrIOSRelease}, allowToUpdate=${Utils.allowToUpdate}');
          }
        } else {
          showDialog(
            context: context,
            //barrierDismissible: false,
            builder: (_) => Dialog(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  const SizedBox(height: 16),
                  Image.network(
                    'https://cdn1.iconfinder.com/data/icons/toolbar-signs/512/OK-512.png',
                    width: 100,
                    height: 100,
                  ),
                  const SizedBox(height: 16),
                  const Text('You have the latest version'), const SizedBox(height: 16),
                ],
              ),
            ),
          );
          debugPrint('ℹ️ [UpdateManager] No update available (state: ${currentState.runtimeType})');
        }
      } catch (e, stackTrace) {
        debugPrint('❌ [UpdateManager] Error in dialog logic: $e');
        debugPrint('📍 StackTrace: $stackTrace');
      }
    });
  }

  void _showUpdateDialog(
    BuildContext context, {
    required String version,
    required bool isMandatory,
    required String apkUrl,
  }) {
    debugPrint('🎨 [UpdateManager] Building update dialog using UpdateAlert...');
    
    showDialog(
      context: context,
      barrierDismissible: !isMandatory,
      builder: (dialogContext) => UpdateAlert(
        currentVersion: Utils.versionApp,
        newVersion: version,
        isMandatory: isMandatory,
        apkUrl: apkUrl,
        ifLogin: false,
      ),
    ).then((_) {
      debugPrint('🔚 [UpdateManager] Dialog closed');
    });
  }

}

