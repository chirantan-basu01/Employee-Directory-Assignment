// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Employee _$EmployeeFromJson(Map<String, dynamic> json) => _Employee(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String,
  department: json['department'] as String,
  role: json['role'] as String,
  location: json['location'] as String,
  joinDate: DateTime.parse(json['joinDate'] as String),
  status: $enumDecode(_$EmployeeStatusEnumMap, json['status']),
);

Map<String, dynamic> _$EmployeeToJson(_Employee instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'phone': instance.phone,
  'department': instance.department,
  'role': instance.role,
  'location': instance.location,
  'joinDate': instance.joinDate.toIso8601String(),
  'status': _$EmployeeStatusEnumMap[instance.status]!,
};

const _$EmployeeStatusEnumMap = {
  EmployeeStatus.active: 'active',
  EmployeeStatus.onLeave: 'onLeave',
};
