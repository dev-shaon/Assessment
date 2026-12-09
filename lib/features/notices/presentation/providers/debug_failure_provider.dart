import 'package:assessment/core/network/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_failure_provider.g.dart';

class DebugFailureState {
  const DebugFailureState({
    this.failNextLoad = false,
    this.failNextSave = false,
  });

  final bool failNextLoad;
  final bool failNextSave;

  DebugFailureState copyWith({bool? failNextLoad, bool? failNextSave}) {
    return DebugFailureState(
      failNextLoad: failNextLoad ?? this.failNextLoad,
      failNextSave: failNextSave ?? this.failNextSave,
    );
  }
}

@Riverpod(keepAlive: true)
class DebugFailureController extends _$DebugFailureController {
  @override
  DebugFailureState build() {
    final interceptor = DioClient.mockInterceptor;

    interceptor.onLoadFailureConsumed = _onLoadFailureConsumed;
    interceptor.onSaveFailureConsumed = _onSaveFailureConsumed;

    return const DebugFailureState();
  }

  void setFailNextLoad(bool value) {
    state = state.copyWith(failNextLoad: value);
    DioClient.mockInterceptor.setFailNextLoad(value);
  }

  void setFailNextSave(bool value) {
    state = state.copyWith(failNextSave: value);
    DioClient.mockInterceptor.setFailNextSave(value);
  }

  void _onLoadFailureConsumed() {
    state = state.copyWith(failNextLoad: false);
  }

  void _onSaveFailureConsumed() {
    state = state.copyWith(failNextSave: false);
  }
}
