// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(employees)
final employeesProvider = EmployeesProvider._();

final class EmployeesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Employee>>,
          List<Employee>,
          FutureOr<List<Employee>>
        >
    with $FutureModifier<List<Employee>>, $FutureProvider<List<Employee>> {
  EmployeesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'employeesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$employeesHash();

  @$internal
  @override
  $FutureProviderElement<List<Employee>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Employee>> create(Ref ref) {
    return employees(ref);
  }
}

String _$employeesHash() => r'487a5ad87e76d824a4c879fe98570e13aa782acc';

@ProviderFor(employeeDetails)
final employeeDetailsProvider = EmployeeDetailsFamily._();

final class EmployeeDetailsProvider
    extends
        $FunctionalProvider<AsyncValue<Employee>, Employee, FutureOr<Employee>>
    with $FutureModifier<Employee>, $FutureProvider<Employee> {
  EmployeeDetailsProvider._({
    required EmployeeDetailsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'employeeDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$employeeDetailsHash();

  @override
  String toString() {
    return r'employeeDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Employee> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Employee> create(Ref ref) {
    final argument = this.argument as String;
    return employeeDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is EmployeeDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$employeeDetailsHash() => r'ed550890bcd43514d43b38d30cd9b0279bf91dd0';

final class EmployeeDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Employee>, String> {
  EmployeeDetailsFamily._()
    : super(
        retry: null,
        name: r'employeeDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  EmployeeDetailsProvider call(String id) =>
      EmployeeDetailsProvider._(argument: id, from: this);

  @override
  String toString() => r'employeeDetailsProvider';
}

@ProviderFor(SearchQuery)
final searchQueryProvider = SearchQueryProvider._();

final class SearchQueryProvider extends $NotifierProvider<SearchQuery, String> {
  SearchQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchQueryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchQueryHash();

  @$internal
  @override
  SearchQuery create() => SearchQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$searchQueryHash() => r'd7661c7cd48d895c1983ea94c0c4b94ff6c761a8';

abstract class _$SearchQuery extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// null = all departments.

@ProviderFor(DepartmentFilter)
final departmentFilterProvider = DepartmentFilterProvider._();

/// null = all departments.
final class DepartmentFilterProvider
    extends $NotifierProvider<DepartmentFilter, String?> {
  /// null = all departments.
  DepartmentFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'departmentFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$departmentFilterHash();

  @$internal
  @override
  DepartmentFilter create() => DepartmentFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$departmentFilterHash() => r'949f606ca677b849e77fe4ec530e78a0dbb53f22';

/// null = all departments.

abstract class _$DepartmentFilter extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(SortOption)
final sortOptionProvider = SortOptionProvider._();

final class SortOptionProvider
    extends $NotifierProvider<SortOption, EmployeeSort> {
  SortOptionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sortOptionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sortOptionHash();

  @$internal
  @override
  SortOption create() => SortOption();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EmployeeSort value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EmployeeSort>(value),
    );
  }
}

String _$sortOptionHash() => r'54ccb77a23b96686635d0b50147922704394efed';

abstract class _$SortOption extends $Notifier<EmployeeSort> {
  EmployeeSort build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<EmployeeSort, EmployeeSort>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<EmployeeSort, EmployeeSort>,
              EmployeeSort,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(filteredEmployees)
final filteredEmployeesProvider = FilteredEmployeesProvider._();

final class FilteredEmployeesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Employee>>,
          List<Employee>,
          FutureOr<List<Employee>>
        >
    with $FutureModifier<List<Employee>>, $FutureProvider<List<Employee>> {
  FilteredEmployeesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredEmployeesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredEmployeesHash();

  @$internal
  @override
  $FutureProviderElement<List<Employee>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Employee>> create(Ref ref) {
    return filteredEmployees(ref);
  }
}

String _$filteredEmployeesHash() => r'2aafa638064f707a6eed0dc005f28b43bcd6b302';
