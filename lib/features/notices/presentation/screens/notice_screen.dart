import 'package:assessment/core/theme/app_colors.dart';
import 'package:assessment/features/notices/domain/entities/notice_entity.dart';
import 'package:assessment/features/notices/presentation/providers/language_switching_provider.dart';
import 'package:assessment/features/notices/presentation/providers/notice_list_provider.dart';
import 'package:assessment/features/notices/presentation/widgets/appbar_widget.dart';
import 'package:assessment/features/notices/presentation/widgets/debug_failure_widget.dart';
import 'package:assessment/features/notices/presentation/widgets/empty_notice_widget.dart';
import 'package:assessment/features/notices/presentation/widgets/error_notice_widget.dart';
import 'package:assessment/features/notices/presentation/widgets/filter_widget.dart';
import 'package:assessment/features/notices/presentation/widgets/notice_list_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

final List<NoticeEntity> _skeletonNotices = List.generate(
  6,
  (index) => NoticeEntity(
    id: 'skeleton_$index',
    category: 'general',
    titleEn: 'Loading notice title here',
    titleBn: 'Loading notice title here',
    bodyEn: '',
    bodyBn: '',
    minutesAgo: 10,
    isRead: true,
  ),
);

class NoticeScreen extends ConsumerWidget {
  const NoticeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    context.locale;

    ref.listen<SaveFailure?>(saveFailureControllerProvider, (previous, next) {
      if (next == null) return;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppColors.c0F2530,
            content: Text(
              next.noticeId == null
                  ? 'snack.mark_all_failed'.tr()
                  : 'snack.save_failed'.tr(),
            ),
            action: SnackBarAction(
              label: 'retry'.tr().toUpperCase(),
              textColor: AppColors.cE5484D,
              onPressed: () {
                ref.read(noticeListControllerProvider.notifier).retry(next);
              },
            ),
          ),
        );
    });

    final noticeAsync = ref.watch(noticeListControllerProvider);
    final switching = ref.watch(languageSwitchingControllerProvider);

    final unreadCount =
        noticeAsync.value?.where((notice) => !notice.isRead).length ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: AppbarWidget(
          title: 'notices'.tr(),
          actionText: 'mark_all_read'.tr(),
          unreadCount: unreadCount,
          onTap: unreadCount > 0
              ? ref.read(noticeListControllerProvider.notifier).markAllAsRead
              : null,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bug_report_outlined),
            tooltip: 'debug.title'.tr(),
            onPressed: () {
              showDialog<void>(
                context: context,
                builder: (context) => const DebugFailureWidget(),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.translate),
            onPressed: switching ? null : () => _switchLanguage(context, ref),
          ),
        ],
      ),
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const FilterWidget(),
                SizedBox(height: 12.h),
                Expanded(
                  child: noticeAsync.when(
                    skipError: false,
                    loading: () => Skeletonizer(
                      enabled: true,
                      effect: const ShimmerEffect(),
                      child: NoticeListWidget(notices: _skeletonNotices),
                    ),
                    error: (error, stackTrace) =>
                        ErrorNoticeWidget(onRetry: () => _refresh(ref)),
                    data: (noticeList) {
                      final notices = ref.watch(
                        filteredNoticesProvider(noticeList),
                      );

                      if (notices.isEmpty) {
                        return _refreshable(ref, EmptyNoticeWidget());
                      }

                      return RefreshIndicator(
                        color: AppColors.c0891B2,
                        backgroundColor: AppColors.cFFFFFF,
                        onRefresh: () => _refresh(ref),
                        child: NoticeListWidget(notices: notices),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          if (switching)
            Positioned.fill(
              child: AbsorbPointer(
                absorbing: true,
                child: Container(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 10.h,
                  ),
                  child: Skeletonizer(
                    enabled: true,
                    effect: const ShimmerEffect(),
                    child: NoticeListWidget(notices: _skeletonNotices),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _switchLanguage(BuildContext context, WidgetRef ref) async {
    final next = context.locale.languageCode == 'bn' ? 'en' : 'bn';

    final switching = ref.read(languageSwitchingControllerProvider.notifier);

    switching.setSwitching(true);

    try {
      await Future.delayed(const Duration(milliseconds: 600));

      if (!context.mounted) return;

      await context.setLocale(Locale(next));
    } finally {
      switching.setSwitching(false);
    }
  }

  Future<void> _refresh(WidgetRef ref) async {
    try {
      final refreshFuture = ref.refresh(noticeListControllerProvider.future);

      await refreshFuture.then<void>((_) {});
    } catch (_) {}
  }

  Widget _refreshable(WidgetRef ref, Widget child) {
    return RefreshIndicator(
      onRefresh: () => _refresh(ref),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(child: child),
            ),
          );
        },
      ),
    );
  }
}
