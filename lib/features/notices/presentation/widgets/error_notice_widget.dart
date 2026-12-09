import 'package:assessment/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ErrorNoticeWidget extends StatelessWidget {
  final VoidCallback onRetry;

  const ErrorNoticeWidget({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 85.r,
            width: 85.r,
            decoration: const BoxDecoration(
              color: Color(0xFFFCEAEA),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.warning_amber_rounded,
              size: 42.sp,
              color: AppColors.c64748B,
            ),
          ),

          SizedBox(height: 12.h),

          Text(
            "Couldn't load notices",
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.c0F2530,
            ),
          ),

          SizedBox(height: 6.h),

          Text(
            'Check your connection and try\nagain.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.c64748B,
              height: 1.4,
            ),
          ),

          SizedBox(height: 12.h),

          ElevatedButton(
            onPressed: onRetry,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.c0891B2,
              foregroundColor: AppColors.cFFFFFF,
              elevation: 0,
              padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 8.h),
              minimumSize: Size(0, 36.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.r),
              ),
            ),
            child: Text(
              'Retry',
              style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
