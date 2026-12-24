import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingo/core/theme/app_color.dart';
import 'package:lingo/core/theme/app_text_style.dart';

class WelcomeCard extends StatelessWidget {
  const WelcomeCard({
    super.key,
    required this.progress,
  });

  final double progress;

  @override
  Widget build(BuildContext context) {
    final percent = (progress * 100).round();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 22.h),
      decoration: BoxDecoration(
        color: AppColor.primary,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'welcome_back'.tr(),
            style: AppTextStyle.headline.copyWith(
              fontSize: 24.sp,
              color: AppColor.onPrimary,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            'your_courses'.tr(),
            style: AppTextStyle.body.copyWith(
              fontSize: 15.sp,
              color: AppColor.onPrimary.withValues(alpha: 0.9),
            ),
          ),
          SizedBox(height: 20.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 8.h,
              backgroundColor: AppColor.onPrimary.withValues(alpha: 0.28),
              valueColor: AlwaysStoppedAnimation<Color>(AppColor.onPrimary),
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            'your_progress'.tr(args: ['$percent']),
            style: AppTextStyle.label.copyWith(
              fontSize: 13.sp,
              color: AppColor.onPrimary.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }
}
