// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardStats _$DashboardStatsFromJson(Map<String, dynamic> json) =>
    _DashboardStats(
      total: (json['total'] as num).toInt(),
      active: (json['active'] as num).toInt(),
      onLeave: (json['onLeave'] as num).toInt(),
      byDepartment: Map<String, int>.from(json['byDepartment'] as Map),
      recentJoiners: (json['recentJoiners'] as List<dynamic>)
          .map((e) => Employee.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DashboardStatsToJson(_DashboardStats instance) =>
    <String, dynamic>{
      'total': instance.total,
      'active': instance.active,
      'onLeave': instance.onLeave,
      'byDepartment': instance.byDepartment,
      'recentJoiners': instance.recentJoiners,
    };
