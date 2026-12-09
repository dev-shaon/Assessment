// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'language_switching_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LanguageSwitchingController)
final languageSwitchingControllerProvider =
    LanguageSwitchingControllerProvider._();

final class LanguageSwitchingControllerProvider
    extends $NotifierProvider<LanguageSwitchingController, bool> {
  LanguageSwitchingControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'languageSwitchingControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$languageSwitchingControllerHash();

  @$internal
  @override
  LanguageSwitchingController create() => LanguageSwitchingController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$languageSwitchingControllerHash() =>
    r'c64ed28afc9ecd0beb3c421c6a2c07e9b83570a7';

abstract class _$LanguageSwitchingController extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
