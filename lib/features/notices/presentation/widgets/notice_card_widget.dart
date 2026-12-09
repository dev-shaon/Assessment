import 'package:assessment/core/theme/app_colors.dart';
import 'package:assessment/features/notices/domain/entities/notice_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoticeCardWidget extends StatelessWidget {
  final NoticeEntity notice;
  final bool isExpanded;
  final VoidCallback onTap;

  const NoticeCardWidget({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isBn = context.locale.languageCode == 'bn';
    final unread = !notice.isRead;
    final faded = !unread && !isExpanded;

    final title = isBn ? notice.titleBn : notice.titleEn;
    final body = isBn ? notice.bodyBn : notice.bodyEn;
    final category = 'category.${notice.category.toLowerCase()}'.tr();
    final meta = '${_formatTime(notice.minutesAgo, isBn)} · $category';

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 250),
      opacity: faded ? 0.6 : 1,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: EdgeInsets.only(bottom: 8.h),
        decoration: BoxDecoration(
          color: AppColors.cFFFFFF,
          borderRadius: BorderRadius.circular(13.r),
          border: Border.all(
            color: unread ? AppColors.c64748B : AppColors.cE2E8F0,
            width: unread ? 1.5 : 1,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(13.r),
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.all(9.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildCategoryIcon(notice.category),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              maxLines: isExpanded ? null : 2,
                              overflow: isExpanded
                                  ? TextOverflow.visible
                                  : TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: unread
                                    ? FontWeight.w800
                                    : FontWeight.w500,
                                color: unread
                                    ? AppColors.c0F2530
                                    : AppColors.c64748B,
                              ),
                            ),
                            SizedBox(height: 3.h),
                            Text(
                              meta,
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: AppColors.c64748B,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (unread) ...[
                        SizedBox(width: 6.w),
                        Text(
                          'new'.tr(),
                          style: TextStyle(
                            color: AppColors.c0891B2,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    child: isExpanded
                        ? Padding(
                            padding: EdgeInsets.only(
                              left: 48.w,
                              top: 12.h,
                              right: 4.w,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Divider(color: AppColors.cE2E8F0, height: 1.h),
                                SizedBox(height: 10.h),
                                Text(
                                  body,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    height: 1.5,
                                    color: AppColors.c0F2530,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryIcon(String category) {
    IconData icon;

    switch (category.toLowerCase()) {
      case 'classes':
        icon = Icons.groups_rounded;
        break;
      case 'exams':
        icon = Icons.assignment_rounded;
        break;
      case 'general':
        icon = Icons.campaign_rounded;
        break;
      default:
        icon = Icons.notifications_rounded;
    }

    return Container(
      height: 38.r,
      width: 38.r,
      decoration: BoxDecoration(
        color: AppColors.cE6F6FA,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Icon(icon, size: 19.r, color: AppColors.c64748B),
    );
  }

  String _formatTime(int minutesAgo, bool isBn) {
    String number(int value) => isBn ? _toBanglaDigits('$value') : '$value';

    if (minutesAgo < 1) {
      return 'time.just_now'.tr();
    } else if (minutesAgo < 60) {
      return 'time.min_ago'.tr(args: [number(minutesAgo)]);
    } else if (minutesAgo < 1440) {
      return 'time.h_ago'.tr(args: [number(minutesAgo ~/ 60)]);
    } else if (minutesAgo < 2880) {
      return 'time.yesterday'.tr();
    } else {
      return 'time.days_ago'.tr(args: [number(minutesAgo ~/ 1440)]);
    }
  }

  String _toBanglaDigits(String input) {
    const english = '0123456789';
    const bangla = '০১২৩৪৫৬৭৮৯';
    return input.split('').map((char) {
      final index = english.indexOf(char);
      return index == -1 ? char : bangla[index];
    }).join();
  }
}
