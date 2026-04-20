part of 'update_cubit.dart';

abstract class UpdateState {
  const UpdateState();
}

/// Initial state
class UpdateInitial extends UpdateState {
  const UpdateInitial();
}

/// Checking for updates from server
class UpdateChecking extends UpdateState {
  const UpdateChecking();
}

/// Update is available with version info and mandatory flag
class UpdateAvailable extends UpdateState {
  final String newVersion;
  final bool isMandatory;
  final String apkUrl;

  const UpdateAvailable({
    required this.newVersion,
    required this.isMandatory,
    required this.apkUrl,
  });
}

/// App is already up to date
class UpdateUpToDate extends UpdateState {
  const UpdateUpToDate();
}

/// Error occurred during update check or download
class UpdateError extends UpdateState {
  final String message;

  const UpdateError(this.message);
}

/// Desktop platform - updates skipped
class UpdateSkippedDesktop extends UpdateState {
  const UpdateSkippedDesktop();
}