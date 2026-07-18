// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'department.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Department _$DepartmentFromJson(Map<String, dynamic> json) => _Department(
  name: json['name'] as String,
  headcount: (json['headcount'] as num).toInt(),
  roles: (json['roles'] as num).toInt(),
  locations: (json['locations'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$DepartmentToJson(_Department instance) =>
    <String, dynamic>{
      'name': instance.name,
      'headcount': instance.headcount,
      'roles': instance.roles,
      'locations': instance.locations,
    };
