import 'package:assessment/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppbarWidget extends StatelessWidget {
  final String title;
  final String actionText;
  final VoidCallback? onTap;

  const AppbarWidget({
    super.key,
    required this.title,
    required this.actionText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: AppColors.c0F2530,
            fontWeight: FontWeight.bold,
          ),
        ),
        InkWell(
          onTap: onTap,
          child: Text(
            actionText,
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.c0891B2,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
