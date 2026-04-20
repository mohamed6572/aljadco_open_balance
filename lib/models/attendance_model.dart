class Attendance {
  final int machineNo;
  final int employeeId;
  final DateTime attendanceTime;
  final DateTime leaveTime;
  final double longitude;
  final double latitude;
  final String attendanceDay;
  final String attendanceMonths;

  Attendance({
    required this.machineNo,
    required this.employeeId,
    required this.attendanceTime,
    required this.leaveTime,
    required this.longitude,
    required this.latitude,
    required this.attendanceDay,
    required this.attendanceMonths,
  });

  factory Attendance.fromJson(Map<String, dynamic> json) {
    return Attendance(
      machineNo: json['machineNo'],
      employeeId: json['employeeId'],
      attendanceTime: DateTime.parse(json['attendanceTime']),
      leaveTime: DateTime.parse(json['leaveTime']),
      longitude: json['longitude'].toDouble(),
      latitude: json['latitude'].toDouble(),
      attendanceDay: json['attendanceDay'],
      attendanceMonths: json['attendanceMonths'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'machineNo': machineNo,
      'employeeId': employeeId,
      'attendanceTime': attendanceTime.toIso8601String(),
      'leaveTime': leaveTime.toIso8601String(),
      'longitude': longitude,
      'latitude': latitude,
      'attendanceDay': attendanceDay,
      'attendanceMonths': attendanceMonths,
    };
  }
}
