import 'package:assessment/features/notices/presentation/providers/notice_list_provider.dart';
import 'package:assessment/features/notices/presentation/widgets/appbar_widget.dart';
import 'package:assessment/features/notices/presentation/widgets/filter_widget.dart';
import 'package:assessment/features/notices/presentation/widgets/notice_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoticeScreen extends ConsumerWidget {
  const NoticeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(noticeListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const AppbarWidget(
          title: 'Notices',
          actionText: 'Mark all read',
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FilterWidget(),
            SizedBox(height: 12.h),
            Expanded(child: NoticeListWidget(notices: notices)),
          ],
        ),
      ),
    );
  }
}
