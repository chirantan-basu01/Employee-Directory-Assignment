import 'package:freezed_annotation/freezed_annotation.dart';

part 'employee.freezed.dart';
part 'employee.g.dart';

enum EmployeeStatus {
  @JsonValue('active')
  active,
  @JsonValue('onLeave')
  onLeave,
}

@freezed
abstract class Employee with _$Employee {
  const factory Employee({
    required String id,
    required String name,
    required String email,
    required String phone,
    required String department,
    required String role,
    required String location,
    required DateTime joinDate,
    required EmployeeStatus status,
  }) = _Employee;

  factory Employee.fromJson(Map<String, dynamic> json) =>
      _$EmployeeFromJson(json);
}
