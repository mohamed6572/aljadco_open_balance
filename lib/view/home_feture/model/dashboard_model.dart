class DashboardModel {
  final bool? isSuccess;
  final int? statusCode;
  final String? message;
  final DashboardObj? obj;
  final String? errorMessage;

  DashboardModel({
    this.isSuccess,
    this.statusCode,
    this.message,
    this.obj,
    this.errorMessage,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      isSuccess: json['IsSuccess'],
      statusCode: json['StatusCode'],
      message: json['Message'],
      obj: json['Obj'] != null ? DashboardObj.fromJson(json['Obj']) : null,
      errorMessage: json['ErrorMessage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'IsSuccess': isSuccess,
      'StatusCode': statusCode,
      'Message': message,
      'Obj': obj?.toJson(),
      'ErrorMessage': errorMessage,
    };
  }
}
class DashboardObj {
  final List<KeyValueModel>? model;

  DashboardObj({
    this.model,

  });

  factory DashboardObj.fromJson(Map<String, dynamic> json) {
    return DashboardObj(
      model: json['model'] != null
          ? List<KeyValueModel>.from(
          json['model'].map((x) => KeyValueModel.fromJson(x)))
          : null,

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'model': model?.map((x) => x.toJson()).toList(),

    };
  }
}

class KeyValueModel {
  final String? key;
  final num? value;

  KeyValueModel({
    this.key,
    this.value,
  });

  factory KeyValueModel.fromJson(Map<String, dynamic> json) {
    return KeyValueModel(
      key: json['Key'],
      value: json['Value'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Key': key,
      'Value': value,
    };
  }
}
