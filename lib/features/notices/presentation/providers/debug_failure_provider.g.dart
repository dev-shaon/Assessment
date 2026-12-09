// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_failure_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DebugFailureController)
final debugFailureControllerProvider = DebugFailureControllerProvider._();

final class DebugFailureControllerProvider
    extends $NotifierProvider<DebugFailureController, DebugFailureState> {
  DebugFailureControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugFailureControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugFailureControllerHash();

  @$internal
  @override
  DebugFailureController create() => DebugFailureController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugFailureState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugFailureState>(value),
    );
  }
}

String _$debugFailureControllerHash() =>
    r'ad1e81d63eecc3900e0dc5251529501d9f459a85';

abstract class _$DebugFailureController extends $Notifier<DebugFailureState> {
  DebugFailureState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DebugFailureState, DebugFailureState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DebugFailureState, DebugFailureState>,
              DebugFailureState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
