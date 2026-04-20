import 'package:flutter/foundation.dart';
import '../models/my_task_model.dart';

@immutable
abstract class MyTasksState {}

class MyTasksInitial extends MyTasksState {}

class MyTasksLoading extends MyTasksState {}

class MyTasksSuccess extends MyTasksState {
  final List<MyTaskModel> tasks;
  MyTasksSuccess(this.tasks);
}

class MyTasksError extends MyTasksState {
  final String message;
  MyTasksError(this.message);
}

class CompleteTaskLoading extends MyTasksState {}

class CompleteTaskSuccess extends MyTasksState {
  final String message;
  CompleteTaskSuccess(this.message);
}

class CompleteTaskError extends MyTasksState {
  final String message;
  CompleteTaskError(this.message);
}
