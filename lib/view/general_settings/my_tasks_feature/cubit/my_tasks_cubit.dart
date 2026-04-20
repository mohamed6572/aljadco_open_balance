import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/my_tasks_repository.dart';
import 'my_tasks_state.dart';

class MyTasksCubit extends Cubit<MyTasksState> {
  final MyTasksRepository repository;

  MyTasksCubit({required this.repository}) : super(MyTasksInitial());

  static MyTasksCubit get(context) => BlocProvider.of(context);

  Future<void> getMyTasks() async {
    emit(MyTasksLoading());
    final response = await repository.getMyTasks();
    if (response.isSuccess == true) {
      emit(MyTasksSuccess(response.obj ?? []));
    } else {
      emit(MyTasksError(response.message ?? response.errorMessage ?? 'Error fetching tasks'));
    }
  }

  Future<void> completeTask({
    required int taskId,
    required String action,
    required String notes,
  }) async {
    emit(CompleteTaskLoading());
    final response = await repository.completeTask(
      taskId: taskId,
      action: action,
      notes: notes,
    );
    if (response.isSuccess == true) {
      emit(CompleteTaskSuccess(response.message ?? 'Task completed successfully'));
      getMyTasks(); // Refresh tasks list
    } else {
      emit(CompleteTaskError(response.message ?? response.errorMessage ?? 'Error completing task'));
    }
  }
}
