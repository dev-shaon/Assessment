import 'package:flutter_riverpod/flutter_riverpod.dart';

class LanguageSwitchingNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setSwitching(bool value) => state = value;
}

final languageSwitchingProvider =
    NotifierProvider<LanguageSwitchingNotifier, bool>(
      LanguageSwitchingNotifier.new,
    );
