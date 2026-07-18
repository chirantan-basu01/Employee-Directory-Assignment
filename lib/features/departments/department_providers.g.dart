// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'department_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(departments)
final departmentsProvider = DepartmentsProvider._();

final class DepartmentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Department>>,
          List<Department>,
          FutureOr<List<Department>>
        >
    with $FutureModifier<List<Department>>, $FutureProvider<List<Department>> {
  DepartmentsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'departmentsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$departmentsHash();

  @$internal
  @override
  $FutureProviderElement<List<Department>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Department>> create(Ref ref) {
    return departments(ref);
  }
}

String _$departmentsHash() => r'af3889b4ecb70aac4f2e58db5198a73839dd8d3a';
