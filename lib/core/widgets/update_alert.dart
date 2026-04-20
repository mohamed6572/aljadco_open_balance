import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/base_url_feature/base_url_feature.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../const/colors.dart';
import '../local_service/key_string.dart';

/// Pure UI component for update alert
/// All logic is driven by Cubit states (no FutureBuilders)
class UpdateAlert extends StatelessWidget {
  final String currentVersion;
  final String newVersion;
  final bool isMandatory;
  final String apkUrl;
  final bool ifLogin;

  const UpdateAlert({
    super.key,
    required this.currentVersion,
    required this.newVersion,
    required this.isMandatory,
    required this.apkUrl,
    this.ifLogin = false,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // Prevent back button if mandatory update
      canPop: !isMandatory,
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              _buildUpdateInfo(),

              const SizedBox(height: 24),

              // 🖼️ Update icon/image
              _buildUpdateImage(),

              const SizedBox(height: 16),

              // 📱 Version information
              _buildVersionInfo(context),

              const SizedBox(height: 24),

              // 🔘 Action buttons
              _buildActionButtons(context),

              const SizedBox(height: 12),

            ],
          ),
        ),
      ),
    );
  }

  /// Display update information and patch details
  Widget _buildUpdateInfo() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.system_update_alt, size: 18, color: Colors.green),
              SizedBox(width: 8),
              Text(
                'Mandatory server update',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          if (isMandatory)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.warning, size: 16, color: Colors.red),
                    const SizedBox(width: 6),
                    Text(
                      '⚠️ Mandatory Update',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.red[700],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// Display update icon/image
  Widget _buildUpdateImage() {
    return Image.network(
      'https://media.istockphoto.com/id/951000828/vector/cloud-download-icon-silhouette-2.jpg?s=612x612&w=0&k=20&c=BBwiSya3nHtLB_O-CMWJFZQsMvQ9QsDxQKKqEtacSOs=',
      width: 100,
      height: 100,
      errorBuilder: (_, __, ___) => Icon(
        Icons.system_update_alt,
        size: 100,
        color: Colors.blue[300],
      ),
    );
  }

  /// Display current and new version
  Widget _buildVersionInfo(BuildContext context) {
    final currentVersionNum = currentVersion.split('V').last;
    return Column(
      children: [
        Text(
          AppLocalizations.of(context)?.translate(keyString.update_available) ??
              'Update Available',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Current:',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  Text(
                    currentVersionNum,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Latest:',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  Text(
                    newVersion,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
              TextButton(onPressed: (){
                Utils.navigateToAndFinish(context, BaseUrlFeature());
              }, child: Text('${AppLocalizations.of(context)?.translate(keyString.change_server_url) }',style: AppStyles.bold16(context).copyWith(color: AppColors.selectedColor),))
            ],
          ),
        ),
      ],
    );
  }

  /// Action buttons (Update Now, Change Server)
  Widget _buildActionButtons(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              launchUrl(
                Uri.parse(apkUrl),
                mode: LaunchMode.externalApplication,
              );
            },
            icon: const Icon(Icons.system_update_alt),
            label: Text(
              'Update Now',
              style: AppStyles.medium16(context),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.selectedColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
      ],
    );
  }

}