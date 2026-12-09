import 'package:assessment/features/notices/presentation/providers/debug_failure_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DebugFailureWidget extends ConsumerWidget {
  const DebugFailureWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final debugState = ref.watch(debugFailureControllerProvider);

    return AlertDialog(
      title: Text('debug.title'.tr()),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('debug.description'.tr()),
          const SizedBox(height: 12),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text('debug.fail_next_load'.tr()),
            value: debugState.failNextLoad,
            onChanged: (value) {
              ref
                  .read(debugFailureControllerProvider.notifier)
                  .setFailNextLoad(value);
            },
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text('debug.fail_next_save'.tr()),
            value: debugState.failNextSave,
            onChanged: (value) {
              ref
                  .read(debugFailureControllerProvider.notifier)
                  .setFailNextSave(value);
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('retry'.tr()),
        ),
      ],
    );
  }
}
