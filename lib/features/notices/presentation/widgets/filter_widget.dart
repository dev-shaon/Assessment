import 'package:assessment/core/theme/app_colors.dart';
import 'package:assessment/features/notices/presentation/providers/notice_filter_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FilterWidget extends ConsumerWidget {
  const FilterWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedFilter = ref.watch(noticeFilterControllerProvider);

    final filters = [
      NoticeFilter.all,
      NoticeFilter.unread,
      NoticeFilter.exams,
      NoticeFilter.classes,
    ];

    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: filters.map((filter) {
        final isSelected = selectedFilter == filter;

        return GestureDetector(
          onTap: () => ref
              .read(noticeFilterControllerProvider.notifier)
              .selectFilter(filter),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.c0891B2 : AppColors.cFFFFFF,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: isSelected ? AppColors.c0891B2 : AppColors.c64748B,
              ),
            ),
            child: Text(
              _filterLabel(filter),
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: isSelected ? AppColors.cFFFFFF : AppColors.c64748B,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  String _filterLabel(NoticeFilter filter) {
    switch (filter) {
      case NoticeFilter.all:
        return 'All';
      case NoticeFilter.unread:
        return 'Unread';
      case NoticeFilter.exams:
        return 'Exams';
      case NoticeFilter.classes:
        return 'Classes';
    }
  }
}
