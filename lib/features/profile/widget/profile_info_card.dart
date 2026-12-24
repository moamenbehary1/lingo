import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingo/core/theme/app_color.dart';
import 'package:lingo/core/theme/app_text_style.dart';

class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.forceLtrValue = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool forceLtrValue;

  @override
  Widget build(BuildContext context) {
    final c = AppColor.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: c.card,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: c.border, width: 1.w),
      ),
      child: Row(
        children: [
          Container(
            width: 46.w,
            height: 46.w,
            decoration: BoxDecoration(
              color: c.primarySoft,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Icon(
              icon,
              color: c.primary,
              size: 22.sp,
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyle.cardTitle.copyWith(
                    fontSize: 15.sp,
                    color: c.text,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  value,
                  textDirection: forceLtrValue ? TextDirection.ltr : null,
                  style: AppTextStyle.body.copyWith(
                    fontSize: 13.sp,
                    color: c.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
