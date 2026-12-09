// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaveFailureController)
final saveFailureControllerProvider = SaveFailureControllerProvider._();

final class SaveFailureControllerProvider
    extends $NotifierProvider<SaveFailureController, SaveFailure?> {
  SaveFailureControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveFailureControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveFailureControllerHash();

  @$internal
  @override
  SaveFailureController create() => SaveFailureController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaveFailure? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaveFailure?>(value),
    );
  }
}

String _$saveFailureControllerHash() =>
    r'ecb661e7177444484308da42bf765a02a77e8276';

abstract class _$SaveFailureController extends $Notifier<SaveFailure?> {
  SaveFailure? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SaveFailure?, SaveFailure?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SaveFailure?, SaveFailure?>,
              SaveFailure?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(NoticeListController)
final noticeListControllerProvider = NoticeListControllerProvider._();

final class NoticeListControllerProvider
    extends $AsyncNotifierProvider<NoticeListController, List<NoticeEntity>> {
  NoticeListControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeListControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeListControllerHash();

  @$internal
  @override
  NoticeListController create() => NoticeListController();
}

String _$noticeListControllerHash() =>
    r'766279de445db52d3c4010bed236ab4141c54a6c';

abstract class _$NoticeListController
    extends $AsyncNotifier<List<NoticeEntity>> {
  FutureOr<List<NoticeEntity>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<NoticeEntity>>, List<NoticeEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<NoticeEntity>>, List<NoticeEntity>>,
              AsyncValue<List<NoticeEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(filteredNotices)
final filteredNoticesProvider = FilteredNoticesFamily._();

final class FilteredNoticesProvider
    extends
        $FunctionalProvider<
          List<NoticeEntity>,
          List<NoticeEntity>,
          List<NoticeEntity>
        >
    with $Provider<List<NoticeEntity>> {
  FilteredNoticesProvider._({
    required FilteredNoticesFamily super.from,
    required List<NoticeEntity> super.argument,
  }) : super(
         retry: null,
         name: r'filteredNoticesProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$filteredNoticesHash();

  @override
  String toString() {
    return r'filteredNoticesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<List<NoticeEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<NoticeEntity> create(Ref ref) {
    final argument = this.argument as List<NoticeEntity>;
    return filteredNotices(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<NoticeEntity> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<NoticeEntity>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is FilteredNoticesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$filteredNoticesHash() => r'180a5e56e1469c78e8057799b0d39a9b81a25729';

final class FilteredNoticesFamily extends $Family
    with $FunctionalFamilyOverride<List<NoticeEntity>, List<NoticeEntity>> {
  FilteredNoticesFamily._()
    : super(
        retry: null,
        name: r'filteredNoticesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  FilteredNoticesProvider call(List<NoticeEntity> notices) =>
      FilteredNoticesProvider._(argument: notices, from: this);

  @override
  String toString() => r'filteredNoticesProvider';
}
