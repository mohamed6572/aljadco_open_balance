part of 'work_flow_setup_cubit.dart';

@immutable
sealed class WorkFlowSetupState {}

final class WorkFlowSetupInitial extends WorkFlowSetupState {}

final class WorkFlowSetupLoading extends WorkFlowSetupState {}

final class WorkFlowSetupSuccess extends WorkFlowSetupState {
  final List<WorkFlowSetupObj> workflows;
  WorkFlowSetupSuccess(this.workflows);
}

final class WorkFlowSetupError extends WorkFlowSetupState {
  final String message;
  WorkFlowSetupError(this.message);
}

final class WorkFlowSetupActionLoading extends WorkFlowSetupState {}

final class WorkFlowSetupActionSuccess extends WorkFlowSetupState {
  final String message;
  WorkFlowSetupActionSuccess(this.message);
}

final class WorkFlowSetupActionError extends WorkFlowSetupState {
  final String message;
  WorkFlowSetupActionError(this.message);
}

// States for Managing Steps
final class WorkFlowStepsUpdated extends WorkFlowSetupState {
  final List<WorkFlowStep> steps;
  WorkFlowStepsUpdated(this.steps);
}

final class WorkFlowSearchUsersLoading extends WorkFlowSetupState {}
final class WorkFlowSearchUsersSuccess extends WorkFlowSetupState {
  final List<dynamic> users;
  WorkFlowSearchUsersSuccess(this.users);
}
final class WorkFlowSearchUsersError extends WorkFlowSetupState {
  final String message;
  WorkFlowSearchUsersError(this.message);
}
