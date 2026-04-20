import '../../../../core/network/remote/dio_service.dart';
import '../../../../core/network/remote/end_points.dart';
import '../../../../core/network/remote/handle_error.dart';
import '../models/workflow_setup_model.dart';
import '../models/employee_model.dart';

class WorkflowSetupRepository {
  final DioService dioService;

  WorkflowSetupRepository({required this.dioService});

  Future<WorkFlowSetupModel> getWorkflows() async {
    try {
      final response = await dioService.getData(url:WORKFLOWTEMPLATES);
      return WorkFlowSetupModel.fromJson(response.data);
    } catch (e) {
      return handleError<WorkFlowSetupModel>(e, WorkFlowSetupModel.new);
    }
  }

  Future<WorkFlowSetupModel> getTemplateById(num id) async {
    try {
      final response = await dioService.getData(
        url:GETTEMPLATEBYID,
        query: {'id': id},
      );
      return WorkFlowSetupModel.fromJson(response.data);
    } catch (e) {
      return handleError<WorkFlowSetupModel>(e, WorkFlowSetupModel.new);
    }
  }

  Future<WorkFlowSetupModel> addWorkflow(
  {
    required String entityName,
    required String entityType,
}
      ) async {
    try {
      final response = await dioService.postData(
        url: CREATEWORKFLOWTEMPLATE,
        data: {
          "name":entityName,
          "entityType":entityType,
        },
      );
      return WorkFlowSetupModel.fromJson(response.data);
    } catch (e) {
      return handleError<WorkFlowSetupModel>(e, WorkFlowSetupModel.new);
    }
  }

  Future<WorkFlowSetupModel> updateWorkflow(WorkFlowSetupObj workflow) async {
    try {
      final response = await dioService.putData(
        url:UPDATEWORKFLOWTEMPLATE,
        query: {'id': workflow.id},
        data: {
          "name":workflow.name,
          "entityType":workflow.entityType,

        },
      );
      return WorkFlowSetupModel.fromJson(response.data);
    } catch (e) {
      return handleError<WorkFlowSetupModel>(e, WorkFlowSetupModel.new);
    }
  }

  Future<WorkFlowSetupModel> deleteWorkflow(num id) async {
    try {
      final response = await dioService.deleteData(
        url: DELETEWORKFLOWTEMPLATE,
        query: {'id': id},
      );
      return WorkFlowSetupModel.fromJson(response.data);
    } catch (e) {
      return handleError<WorkFlowSetupModel>(e, WorkFlowSetupModel.new);
    }
  }

  Future<EmployeeResponseModel> searchEmployees(String term) async {
    try {
      final response = await dioService.getData(
        url: SEARCHEMPLOYEES,
        query: {'term': term},
      );
      return EmployeeResponseModel.fromJson(response.data);
    } catch (e) {
      return handleError<EmployeeResponseModel>(e, EmployeeResponseModel.new);
    }
  }

  Future<ApiError> updateSteps({required num templateId, required List<WorkFlowStep> steps}) async {
    try {
      final response = await dioService.putData(
        url: UPDATEWORKFLOWSTEPS,
        query: {'templateId': templateId},
        data: steps.map((s) => s.toUpdateJson()).toList(),
      );
      return ApiError.fromJson(response.data);
    } catch (e) {
      return handleError<ApiError>(e, ApiError.new);
    }
  }
}