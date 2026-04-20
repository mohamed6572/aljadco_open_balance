import 'package:flutter/material.dart';
import '../utils/utils.dart';

@Deprecated('Use UpdateCubit.checkAppUpdate via UpdateManager instead.')
class ShorebirdHelper {
  ShorebirdHelper(this._context);

  final BuildContext _context;
  Future<void> init() async {}

  Future<void> checkForUpdate() async {
    if (!_context.mounted) return;
    Utils.snackBarSuccess(
      _context,
      message: 'Updates are now handled by server version checks.',
    );
  }
}