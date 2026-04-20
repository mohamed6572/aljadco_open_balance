class RolesModel {
  bool? isSuccess;
  num? statusCode;
  dynamic? message;
  Obj? obj;
  dynamic? errorMessage;

  RolesModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  RolesModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? new Obj.fromJson(json['Obj']) : null;
    errorMessage = json['ErrorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IsSuccess'] = this.isSuccess;
    data['StatusCode'] = this.statusCode;
    data['Message'] = this.message;
    if (this.obj != null) {
      data['Obj'] = this.obj!.toJson();
    }
    data['ErrorMessage'] = this.errorMessage;
    return data;
  }
}

class Obj {
  num? id;
  String? nameAr;
  List<Screens>? screens;

  Obj({this.id, this.nameAr, this.screens});

  Obj.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    nameAr = json['NameAr'];
    if (json['Screens'] != null) {
      screens = <Screens>[];
      json['Screens'].forEach((v) {
        screens!.add(new Screens.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['NameAr'] = this.nameAr;
    if (this.screens != null) {
      data['Screens'] = this.screens!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Screens {
  num? id;
  num? branchId;
  num? permissinRoleGroupId;
  num? no;
  num? parentNo;
  String? nameAr;
  String? nameEn;
  num? screen;
  num? screenType;
  bool? allow;
  List<MainChildren>? children;
  List<dynamic>? viewActionType;

  Screens(
      {this.id,
        this.branchId,
        this.permissinRoleGroupId,
        this.no,
        this.parentNo,
        this.nameAr,
        this.nameEn,
        this.screen,
        this.screenType,
        this.allow,
        this.children,
        this.viewActionType});

  Screens.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchId = json['BranchId'];
    permissinRoleGroupId = json['PermissinRoleGroupId'];
    no = json['No'];
    parentNo = json['ParentNo'];
    nameAr = json['NameAr'];
    nameEn = json['NameEn'];
    screen = json['Screen'];
    screenType = json['ScreenType'];
    allow = json['Allow'];
    if (json['Children'] != null) {
      children = <MainChildren>[];
      json['Children'].forEach((v) {
        children!.add(new MainChildren.fromJson(v));
      });
    }
    if (json['ViewActionType'] != null) {
      viewActionType = <dynamic>[];
      json['ViewActionType'].forEach((v) {
        viewActionType!.add(v);
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchId'] = this.branchId;
    data['PermissinRoleGroupId'] = this.permissinRoleGroupId;
    data['No'] = this.no;
    data['ParentNo'] = this.parentNo;
    data['NameAr'] = this.nameAr;
    data['NameEn'] = this.nameEn;
    data['Screen'] = this.screen;
    data['ScreenType'] = this.screenType;
    data['Allow'] = this.allow;
    if (this.children != null) {
      data['Children'] = this.children!.map((v) => v.toJson()).toList();
    }
    if (this.viewActionType != null) {
      // REMOVE .map((v) => v.toJson()) because v is dynamic/Map
      data['ViewActionType'] = this.viewActionType;
    }
    // if (this.children != null) {
    //   data['Children'] = this.children!.map((v) => v.toJson()).toList();
    // }
    // if (this.viewActionType != null) {
    //   data['ViewActionType'] =
    //       this.viewActionType!.map((v) => v.toJson()).toList();
    // }
    return data;
  }
}

class MainChildren {
  num? id;
  num? branchId;
  num? permissinRoleGroupId;
  num? no;
  num? parentNo;
  String? nameAr;
  String? nameEn;
  num? screen;
  num? screenType;
  bool? allow;
  List<SecoundChildren>? children;
  List<dynamic>? viewActionType;

  MainChildren(
      {this.id,
        this.branchId,
        this.permissinRoleGroupId,
        this.no,
        this.parentNo,
        this.nameAr,
        this.nameEn,
        this.screen,
        this.screenType,
        this.allow,
        this.children,
        this.viewActionType});

  MainChildren.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchId = json['BranchId'];
    permissinRoleGroupId = json['PermissinRoleGroupId'];
    no = json['No'];
    parentNo = json['ParentNo'];
    nameAr = json['NameAr'];
    nameEn = json['NameEn'];
    screen = json['Screen'];
    screenType = json['ScreenType'];
    allow = json['Allow'];
    if (json['Children'] != null) {
      children = <SecoundChildren>[];
      json['Children'].forEach((v) {
        children!.add(new SecoundChildren.fromJson(v));
      });
    }
    if (json['ViewActionType'] != null) {
      viewActionType = <dynamic>[];
      json['ViewActionType'].forEach((v) {
        viewActionType!.add(v);
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchId'] = this.branchId;
    data['PermissinRoleGroupId'] = this.permissinRoleGroupId;
    data['No'] = this.no;
    data['ParentNo'] = this.parentNo;
    data['NameAr'] = this.nameAr;
    data['NameEn'] = this.nameEn;
    data['Screen'] = this.screen;
    data['ScreenType'] = this.screenType;
    data['Allow'] = this.allow;
    if (this.children != null) {
      data['Children'] = this.children!.map((v) => v.toJson()).toList();
    }
    if (this.viewActionType != null) {
      data['ViewActionType'] = this.viewActionType; // Fix here
    }
    // if (this.children != null) {
    //   data['Children'] = this.children!.map((v) => v.toJson()).toList();
    // }
    // if (this.viewActionType != null) {
    //   data['ViewActionType'] =
    //       this.viewActionType!.map((v) => v.toJson()).toList();
    // }
    return data;
  }
}class SecoundChildren {
  num? id;
  num? branchId;
  num? permissinRoleGroupId;
  num? no;
  num? parentNo;
  String? nameAr;
  String? nameEn;
  num? screen;
  num? screenType;
  bool? allow;
  List<dynamic>? children;
  List<dynamic>? viewActionType;

  SecoundChildren(
      {this.id,
        this.branchId,
        this.permissinRoleGroupId,
        this.no,
        this.parentNo,
        this.nameAr,
        this.nameEn,
        this.screen,
        this.screenType,
        this.allow,
        this.children,
        this.viewActionType});

  SecoundChildren.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchId = json['BranchId'];
    permissinRoleGroupId = json['PermissinRoleGroupId'];
    no = json['No'];
    parentNo = json['ParentNo'];
    nameAr = json['NameAr'];
    nameEn = json['NameEn'];
    screen = json['Screen'];
    screenType = json['ScreenType'];
    allow = json['Allow'];
    if (json['Children'] != null) {
      children = <dynamic>[];
      json['Children'].forEach((v) {
        children!.add(v);
      });
    }
    if (json['ViewActionType'] != null) {
      viewActionType = <dynamic>[];
      json['ViewActionType'].forEach((v) {
        viewActionType!.add(v);
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchId'] = this.branchId;
    data['PermissinRoleGroupId'] = this.permissinRoleGroupId;
    data['No'] = this.no;
    data['ParentNo'] = this.parentNo;
    data['NameAr'] = this.nameAr;
    data['NameEn'] = this.nameEn;
    data['Screen'] = this.screen;
    data['ScreenType'] = this.screenType;
    data['Allow'] = this.allow;
    if (this.children != null) {
      data['Children'] = this.children!.map((v) => v.toJson()).toList();
    }
    if (data['ViewActionType'] != null) {
      viewActionType = <dynamic>[];
      data['ViewActionType'].forEach((v) {
        viewActionType!.add(v);
      });
    }
    return data;
  }
}
