import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/workflow_setup_model.dart';
import '../models/employee_model.dart';
import '../repository/workflow_setup_repository.dart';

part 'work_flow_setup_state.dart';

class WorkFlowSetupCubit extends Cubit<WorkFlowSetupState> {
  final WorkflowSetupRepository repository;
  WorkFlowSetupCubit(this.repository) : super(WorkFlowSetupInitial());

  static WorkFlowSetupCubit get(context) => BlocProvider.of(context);

  List<WorkFlowSetupObj> workflows = [];
  
  // Entity Types with Arabic Labels
  final List<Map<String, String>> entityTypes = [
    {'key': 'SalesInvoice', 'label': 'فاتورة البيع'},
    {'key': 'PurchaseInvoice', 'label': 'فاتورة مشتريات'},
    {'key': 'BuyInvoice', 'label': 'فاتورة مشتريات (Buy)'},
    {'key': 'TreasuryTransaction', 'label': 'أمر قبض'},
    {'key': 'TreasuryTransactionOut', 'label': 'أمر صرف'},
    {'key': 'Transfer', 'label': 'التحويل'},
    {'key': 'PurchaseOrder', 'label': 'أمر شراء'},
    {'key': 'SalesOrder', 'label': 'طلب بيع'},
    {'key': 'LeaveRequest', 'label': 'طلب إجازة'},
    {'key': 'ExpenseRequest', 'label': 'طلب مصروفات'},
    {'key': 'CheckOut', 'label': 'شيك صادر'},
    {'key': 'CheckIn', 'label': 'شيك وارد'},
  ];

  List<Map<String, dynamic>> users = [
    {'Id': 1, 'Name': 'Admin'},
    {'Id': 2, 'Name': 'Manager'},
    {'Id': 3, 'Name': 'AbtkarAdmin'},
  ];
  List<String> statuses = ['Pending', 'Approved', 'Rejected', 'Completed'];

  Future<void> getWorkflows() async {
    emit(WorkFlowSetupLoading());
    final result = await repository.getWorkflows();
    if (result.isSuccess ?? false) {
      if (result.obj is List) {
        workflows = result.obj as List<WorkFlowSetupObj>;
      } else if (result.obj is WorkFlowSetupObj) {
        workflows = [result.obj as WorkFlowSetupObj];
      }
      emit(WorkFlowSetupSuccess(workflows));
    } else {
      emit(WorkFlowSetupError(result.message ?? 'Unknown error'));
    }
  }

  Future<void> getTemplateById(num id) async {
    emit(WorkFlowSetupActionLoading());
    final result = await repository.getTemplateById(id);
    if (result.isSuccess ?? false) {
      final template = result.obj as WorkFlowSetupObj;
      setSteps(template.steps);
      emit(WorkFlowStepsUpdated(List.from(currentSteps)));
    } else {
      emit(WorkFlowSetupActionError(result.message ?? 'Failed to fetch steps'));
    }
  }

  Future<void> addWorkflow(WorkFlowSetupObj workflow) async {
    emit(WorkFlowSetupActionLoading());
    final result = await repository.addWorkflow(
      entityName: workflow.name ?? '',
      entityType: workflow.entityType ?? '',
    );
    if (result.isSuccess ?? false) {
      await getWorkflows();
      emit(WorkFlowSetupActionSuccess(result.message ?? 'Added successfully'));
    } else {
      emit(WorkFlowSetupActionError(result.message ?? 'Failed to add'));
    }
  }

  Future<void> updateWorkflow(WorkFlowSetupObj workflow) async {
    emit(WorkFlowSetupActionLoading());
    final result = await repository.updateWorkflow(workflow);
    if (result.isSuccess ?? false) {
      await getWorkflows();
      emit(WorkFlowSetupActionSuccess(result.message ?? 'Updated successfully'));
    } else {
      emit(WorkFlowSetupActionError(result.message ?? 'Failed to update'));
    }
  }

  Future<void> deleteWorkflow(num id) async {
    emit(WorkFlowSetupActionLoading());
    final result = await repository.deleteWorkflow(id);
    if (result.isSuccess ?? false) {
      await getWorkflows();
      emit(WorkFlowSetupActionSuccess(result.message ?? 'Deleted successfully'));
    } else {
      emit(WorkFlowSetupActionError(result.message ?? 'Failed to delete'));
    }
  }

  // MANAGING STEPS LOCALLY BEFORE SAVING
  List<WorkFlowStep> currentSteps = [];

  void setSteps(List<WorkFlowStep>? steps) {
    currentSteps = steps != null ? List.from(steps) : [];
    emit(WorkFlowStepsUpdated(List.from(currentSteps)));
  }

  void addStep() {
    currentSteps.add(WorkFlowStep(
      name: '',
      order: currentSteps.length + 1,
      transitions: [],
    ));
    emit(WorkFlowStepsUpdated(List.from(currentSteps)));
  }

  void removeStep(int index) {
    currentSteps.removeAt(index);
    // Update sequences
    for (int i = 0; i < currentSteps.length; i++) {
      currentSteps[i].order = i + 1;
    }
    emit(WorkFlowStepsUpdated(List.from(currentSteps)));
  }

  void updateStep(int index, WorkFlowStep step) {
    currentSteps[index] = step;
    emit(WorkFlowStepsUpdated(List.from(currentSteps)));
  }

  void addTransition(int stepIndex) {
    if (currentSteps[stepIndex].transitions == null) {
      currentSteps[stepIndex].transitions = [];
    }
    currentSteps[stepIndex].transitions!.add(WorkFlowTransition(
      actionName: '',
      finalStatus: 'Pending',
    ));
    emit(WorkFlowStepsUpdated(List.from(currentSteps)));
  }

  void removeTransition(int stepIndex, int transitionIndex) {
    currentSteps[stepIndex].transitions!.removeAt(transitionIndex);
    emit(WorkFlowStepsUpdated(List.from(currentSteps)));
  }

  List<EmployeeObj> searchedUsers = [];
  Future<void> searchEmployees(String term) async {
    if (term.isEmpty) {
      searchedUsers = [];
      emit(WorkFlowSearchUsersSuccess(searchedUsers));
      return;
    }
    emit(WorkFlowSearchUsersLoading());
    final result = await repository.searchEmployees(term);
    if (result.isSuccess ?? false) {
      searchedUsers = result.obj ?? [];
      emit(WorkFlowSearchUsersSuccess(searchedUsers));
    } else {
      emit(WorkFlowSearchUsersError(result.message ?? 'Search failed'));
    }
  }

  Future<void> updateSteps(num templateId) async {
    debugPrint('Updating steps for template $templateId with ${currentSteps.length} steps');
    debugPrint('Steps data: ${currentSteps.map((s) => s.toUpdateJson()).toList()}');
    emit(WorkFlowSetupActionLoading());
    final result = await repository.updateSteps(
      templateId: templateId,
      steps: currentSteps,
    );
    if (result.isSuccess ?? false) {
      emit(WorkFlowSetupActionSuccess(result.message ?? 'Steps updated successfully'));
    } else {
      emit(WorkFlowSetupActionError(result.message ?? 'Failed to update steps'));
    }
  }
}
