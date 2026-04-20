class WorkFlowSetupModel {
  bool? isSuccess;
  num? statusCode;
  dynamic message;
  dynamic obj; // Can be List<WorkFlowSetupObj> or a single WorkFlowSetupObj
  dynamic errorMessage;

  WorkFlowSetupModel({this.isSuccess, this.statusCode, this.message, this.obj, this.errorMessage});

  WorkFlowSetupModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    if (json['Obj'] != null) {
      if (json['Obj'] is List) {
        obj = <WorkFlowSetupObj>[];
        json['Obj'].forEach((v) {
          obj!.add(WorkFlowSetupObj.fromJson(v));
        });
      } else {
        obj = WorkFlowSetupObj.fromJson(json['Obj']);
      }
    }
    errorMessage = json['ErrorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsSuccess'] = isSuccess;
    data['StatusCode'] = statusCode;
    data['Message'] = message;
    if (obj != null) {
      if (obj is List) {
        data['Obj'] = obj.map((v) => v.toJson()).toList();
      } else {
        data['Obj'] = obj.toJson();
      }
    }
    data['ErrorMessage'] = errorMessage;
    return data;
  }
}

class WorkFlowSetupObj {
  num? id;
  String? name;
  String? entityType;
  bool? isActive;
  num? stepCount;
  List<WorkFlowStep>? steps;

  WorkFlowSetupObj({this.id, this.name, this.entityType, this.isActive, this.stepCount, this.steps});

  WorkFlowSetupObj.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    entityType = json['EntityType'];
    isActive = json['IsActive'];
    stepCount = json['StepCount'];
    if (json['Steps'] != null) {
      steps = <WorkFlowStep>[];
      json['Steps'].forEach((v) {
        steps!.add(WorkFlowStep.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['Name'] = name;
    data['EntityType'] = entityType;
    data['IsActive'] = isActive;
    data['StepCount'] = stepCount;
    if (steps != null) {
      data['Steps'] = steps!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class WorkFlowStep {
  num? id;
  String? name;
  num? order;
  num? userId;
  String? userName;
  num? roleId;
  String? roleName;
  List<WorkFlowTransition>? transitions;

  WorkFlowStep({
    this.id,
    this.name,
    this.order,
    this.userId,
    this.userName,
    this.roleId,
    this.roleName,
    this.transitions,
  });

  WorkFlowStep.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    order = json['Order'];
    userId = json['AssignedUserId'];
    userName = json['AssignedUserName'];
    roleId = json['AssignedRoleId'];
    roleName = json['AssignedRoleName'];
    if (json['Transitions'] != null) {
      transitions = <WorkFlowTransition>[];
      json['Transitions'].forEach((v) {
        transitions!.add(WorkFlowTransition.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['Name'] = name;
    data['Order'] = order;
    data['AssignedUserId'] = userId;
    data['AssignedUserName'] = userName;
    data['AssignedRoleId'] = roleId;
    data['AssignedRoleName'] = roleName;
    if (transitions != null) {
      data['Transitions'] = transitions!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  Map<String, dynamic> toUpdateJson() {
    return {
   if(id !=null)   "id": id,
   if(name !=null)   "name": name,
      if(order !=null)  "order": order,
      if(userId !=null)    "assignedUserId": userId,
      if(roleId !=null)"assignedRoleId": roleId,
      if(transitions !=null)    "transitions": transitions?.map((t) => t.toUpdateJson()).toList() ?? [],
    };
  }
}

class WorkFlowTransition {
  num? id;
  String? actionName;
  num? nextStepId;
  String? nextStepName;
  String? finalStatus;

  WorkFlowTransition({this.id, this.actionName, this.nextStepId, this.nextStepName, this.finalStatus});

  WorkFlowTransition.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    actionName = json['Action']; // Unified key from JSON: "Action"
    nextStepId = json['ToStepId']; // Unified key from JSON: "ToStepId"
    nextStepName = json['ToStepName']; // Unified key from JSON: "ToStepName"
    finalStatus = json['FinalStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['Action'] = actionName;
    data['ToStepId'] = nextStepId;
    data['ToStepName'] = nextStepName;
    data['FinalStatus'] = finalStatus;
    return data;
  }

  Map<String, dynamic> toUpdateJson() {
    return {
      if(actionName!=null)   "action": actionName??'"',
   if(nextStepId!=null)   "toStepId": nextStepId??0,
         "finalStatus": finalStatus??'"',
    };
  }
}
