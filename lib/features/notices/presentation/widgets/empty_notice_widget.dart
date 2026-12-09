import 'package:assessment/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyNoticeWidget extends StatelessWidget {
  const EmptyNoticeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 85.r,
            width: 85.r,
            decoration: BoxDecoration(
              color: AppColors.cE6F6FA,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.campaign_rounded,
              size: 42.sp,
              color: AppColors.c0891B2,
            ),
          ),

          SizedBox(height: 12.h),

          Text(
            'No notices yet',
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.c0F2530,
            ),
          ),

          SizedBox(height: 6.h),

          Text(
            'New notices from your school\nshow up here',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.c64748B,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
