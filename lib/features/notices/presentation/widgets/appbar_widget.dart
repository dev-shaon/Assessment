import 'package:assessment/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppbarWidget extends StatelessWidget {
  final String title;
  final String actionText;
  final int unreadCount;
  final VoidCallback? onTap;

  const AppbarWidget({
    super.key,
    required this.title,
    required this.actionText,
    this.unreadCount = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              title,
              style: TextStyle(
                color: AppColors.c0F2530,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (unreadCount > 0) ...[
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: AppColors.c0891B2,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  '$unreadCount',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.cFFFFFF,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ],
        ),
        InkWell(
          onTap: onTap,
          child: Text(
            actionText,
            style: TextStyle(
              fontSize: 16.sp,
              color: onTap == null ? AppColors.c64748B : AppColors.c0891B2,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
