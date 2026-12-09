// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expanded_notice_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ExpandedNoticeController)
final expandedNoticeControllerProvider = ExpandedNoticeControllerProvider._();

final class ExpandedNoticeControllerProvider
    extends $NotifierProvider<ExpandedNoticeController, String?> {
  ExpandedNoticeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expandedNoticeControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expandedNoticeControllerHash();

  @$internal
  @override
  ExpandedNoticeController create() => ExpandedNoticeController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$expandedNoticeControllerHash() =>
    r'792c302b6824cb27964e777c49d91f1c93760990';

abstract class _$ExpandedNoticeController extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
