import 'package:assessment/features/notices/domain/entities/notice_entity.dart';
import 'package:assessment/features/notices/presentation/providers/expanded_notice_provider.dart';
import 'package:assessment/features/notices/presentation/providers/notice_list_provider.dart';
import 'package:assessment/features/notices/presentation/widgets/notice_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoticeListWidget extends ConsumerWidget {
  final List<NoticeEntity> notices;

  const NoticeListWidget({super.key, required this.notices});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expandedId = ref.watch(expandedNoticeControllerProvider);

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: notices.length,
      itemBuilder: (context, index) {
        final notice = notices[index];

        return NoticeCardWidget(
          notice: notice,
          isExpanded: expandedId == notice.id,
          onTap: () {
            ref
                .read(expandedNoticeControllerProvider.notifier)
                .toggle(notice.id);

            if (!notice.isRead) {
              ref
                  .read(noticeListControllerProvider.notifier)
                  .markAsRead(notice.id);
            }
          },
        );
      },
    );
  }
}
