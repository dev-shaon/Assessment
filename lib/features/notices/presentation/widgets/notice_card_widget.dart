import 'package:assessment/core/theme/app_colors.dart';
import 'package:assessment/features/notices/domain/entities/notice_entity.dart';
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
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: EdgeInsets.only(bottom: 8.h),
      decoration: BoxDecoration(
        color: AppColors.cFFFFFF,
        borderRadius: BorderRadius.circular(13.r),
        border: Border.all(
          color: notice.isRead ? AppColors.cE2E8F0 : AppColors.cE2E8F0,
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
                            notice.titleEn,
                            maxLines: isExpanded ? null : 2,
                            overflow: isExpanded
                                ? TextOverflow.visible
                                : TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                              color: notice.isRead
                                  ? AppColors.c64748B
                                  : AppColors.c0F2530,
                            ),
                          ),
                          SizedBox(height: 3.h),
                          Text(
                            '${_formatTime(notice.publishedAt)} · ${notice.category}',
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: AppColors.c64748B,
                            ),
                          ),
                        ],
                      ),
                    ),

                    if (!notice.isRead) ...[
                      SizedBox(width: 6.w),
                      Text(
                        'New',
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
                                notice.bodyEn,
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

  String _formatTime(String publishedAt) {
    final date = DateTime.tryParse(publishedAt);

    if (date == null) return '';

    final difference = DateTime.now().difference(date.toLocal());

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} h ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
