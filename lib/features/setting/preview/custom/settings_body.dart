import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingo/core/theme/app_color.dart';
import 'package:lingo/core/theme/app_text_style.dart';
import 'package:lingo/features/setting/widget/setting_tile.dart';

class SettingsBody extends StatefulWidget {
  const SettingsBody({super.key});

  @override
  State<SettingsBody> createState() => _SettingsBodyState();
}

class _SettingsBodyState extends State<SettingsBody> {
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'settings'.tr(),
            style: AppTextStyle.title.copyWith(
              fontSize: 22.sp,
              fontWeight: FontWeight.w500,
              color: AppColor.text,
            ),
          ),
          SizedBox(height: 22.h),
          Text(
            'appearance'.tr(),
            style: AppTextStyle.body.copyWith(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppColor.textSecondary,
            ),
          ),
          SizedBox(height: 10.h),
          SettingTile(
            icon: Icons.dark_mode_outlined,
            title: 'dark_mode'.tr(),
            onTap: () => setState(() => _isDark = !_isDark),
            trailing: Switch(
              value: _isDark,
              activeTrackColor: AppColor.primary,
              activeThumbColor: AppColor.onPrimary,
              inactiveThumbColor: AppColor.textSecondary,
              inactiveTrackColor: Colors.transparent,
              trackOutlineColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? AppColor.primary
                    : AppColor.textSecondary,
              ),
              onChanged: (value) => setState(() => _isDark = value),
            ),
          ),
          SizedBox(height: 22.h),
          Text(
            'general'.tr(),
            style: AppTextStyle.body.copyWith(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppColor.textSecondary,
            ),
          ),
          SizedBox(height: 10.h),
          SettingTile(
            icon: Icons.language_rounded,
            title: 'language'.tr(),
            trailing: PopupMenuButton<Locale>(
              initialValue: context.locale,
              color: AppColor.card,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14.r),
                side: BorderSide(color: AppColor.border),
              ),
              onSelected: (locale) {
                context.setLocale(locale);
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: const Locale('en'),
                  child: Text(
                    'English',
                    style: AppTextStyle.body.copyWith(color: AppColor.text),
                  ),
                ),
                PopupMenuItem(
                  value: const Locale('ar'),
                  child: Text(
                    'العربية',
                    style: AppTextStyle.body.copyWith(color: AppColor.text),
                  ),
                ),
              ],
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    isArabic ? 'العربية' : 'English',
                    style: AppTextStyle.cardTitle.copyWith(
                      fontSize: 14.sp,
                      color: AppColor.primary,
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Icon(
                    Icons.arrow_drop_down_rounded,
                    color: AppColor.primary,
                    size: 20.sp,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 12.h),
          SettingTile(
            icon: Icons.notifications_none_rounded,
            title: 'notifications'.tr(),
            onTap: () {},
          ),
          SizedBox(height: 12.h),
          SettingTile(
            icon: Icons.logout_rounded,
            title: 'log_out'.tr(),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
