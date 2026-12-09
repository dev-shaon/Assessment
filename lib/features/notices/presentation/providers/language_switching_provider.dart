import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'language_switching_provider.g.dart';

@Riverpod(keepAlive: true)
class LanguageSwitchingController extends _$LanguageSwitchingController {
  @override
  bool build() => false;

  void setSwitching(bool value) => state = value;
}
