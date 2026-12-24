import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingo/core/theme/app_color.dart';
import 'package:lingo/core/theme/app_text_style.dart';
import 'package:lingo/features/profile/widget/profile_info_card.dart';
import 'package:lingo/features/profile/widget/stat_card.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'profile'.tr(),
            style: AppTextStyle.title.copyWith(
              fontSize: 22.sp,
              fontWeight: FontWeight.w500,
              color: AppColor.text,
            ),
          ),
          SizedBox(height: 20.h),
          Center(
            child: Column(
              children: [
                Container(
                  width: 100.w,
                  height: 100.w,
                  decoration: BoxDecoration(
                    color: AppColor.primarySoft,
                    shape: BoxShape.circle,
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    'assets/images/avatar.png',
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 14.h),
                Text(
                  'Ahmed Ali',
                  style: AppTextStyle.headline.copyWith(
                    fontSize: 22.sp,
                    color: AppColor.text,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'job_title'.tr(),
                  style: AppTextStyle.body.copyWith(
                    fontSize: 15.sp,
                    color: AppColor.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          Row(
            children: [
              StatCard(value: '3', label: 'courses'.tr()),
              SizedBox(width: 12.w),
              StatCard(value: '25', label: 'lessons'.tr()),
              SizedBox(width: 12.w),
              StatCard(value: '2', label: 'certificates'.tr()),
            ],
          ),
          SizedBox(height: 16.h),
          ProfileInfoCard(
            icon: Icons.mail_outline_rounded,
            label: 'email'.tr(),
            value: 'ahmed@example.com',
            forceLtrValue: true,
          ),
          SizedBox(height: 12.h),
          ProfileInfoCard(
            icon: Icons.smartphone_rounded,
            label: 'phone'.tr(),
            value: '+20 100 000 0000',
            forceLtrValue: true,
          ),
          SizedBox(height: 12.h),
          ProfileInfoCard(
            icon: Icons.location_on_outlined,
            label: 'location'.tr(),
            value: 'cairo_egypt'.tr(),
          ),
          SizedBox(height: 20.h),
          SizedBox(
            width: double.infinity,
            height: 52.h,
            child: FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: AppColor.primary,
                foregroundColor: AppColor.onPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
              child: Text(
                'edit_profile'.tr(),
                style: AppTextStyle.button.copyWith(
                  fontSize: 15.sp,
                  color: AppColor.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
