import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingo/core/theme/app_color.dart';
import 'package:lingo/core/theme/app_text_style.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.lessonsCount,
    this.onTap,
  });

  final String imagePath;
  final String title;
  final int lessonsCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = AppColor.of(context);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: c.card,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: c.border, width: 1.w),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14.r),
              child: Image.asset(
                imagePath,
                width: 52.w,
                height: 52.w,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyle.cardTitle.copyWith(
                      fontSize: 16.sp,
                      color: c.text,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    'lessons_count'.tr(args: ['$lessonsCount']),
                    style: AppTextStyle.body.copyWith(
                      fontSize: 13.sp,
                      color: c.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: c.textSecondary,
              size: 24.sp,
            ),
          ],
        ),
      ),
    );
  }
}
